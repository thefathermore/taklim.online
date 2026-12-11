import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/date_key.dart';
import '../../../core/utils/google_drive_url_parser.dart';
import '../../documents/application/pdf_chunk_matcher.dart';
import '../../documents/data/google_drive_client.dart';
import '../../documents/data/local_pdf_store.dart';
import '../../documents/data/pdf_text_extractor.dart';
import '../../ingestion/application/ingestion_queue_service.dart';
import '../../notifications/application/notification_coordinator.dart';
import '../data/youtube_metadata_source.dart';

class ProgramService {
  ProgramService({
    required this.db,
    required this.clock,
    required this.driveClient,
    required this.pdfStore,
    required this.pdfExtractor,
    required this.pdfMatcher,
    required this.ingestionQueue,
    this.notificationCoordinator,
  });

  final AppDatabase db;
  final Clock clock;
  final GoogleDriveClient driveClient;
  final LocalPdfStore pdfStore;
  final PdfTextExtractor pdfExtractor;
  final PdfChunkMatcher pdfMatcher;
  final IngestionQueueService ingestionQueue;
  final NotificationCoordinator? notificationCoordinator;

  Future<int> createProgram({
    required String name,
    required String quizLanguage,
    required String preferredMode,
    required List<VideoPreview> videos,
    int? windowStartMin,
    int? windowEndMin,
    int? reminderLeadMin,
    int? holidayWeekday,
    int? quizWeekday,
  }) async {
    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    final settings = await db.getOrCreateSettings();

    // Inherit existing active program's config if not explicitly provided.
    int ws = windowStartMin ?? AppConstants.defaultWindowStartMin;
    int we = windowEndMin ?? AppConstants.defaultWindowEndMin;
    int rl = reminderLeadMin ?? AppConstants.defaultReminderLeadMin;
    int hw = holidayWeekday ?? AppConstants.defaultHolidayWeekday;
    int qw = quizWeekday ?? AppConstants.defaultQuizWeekday;

    if (settings.activeProgramId != null && windowStartMin == null) {
      final latestCfg = await (db.select(db.programConfigVersions)
            ..where((t) => t.programId.equals(settings.activeProgramId!))
            ..orderBy([(t) => OrderingTerm.desc(t.id)])
            ..limit(1))
          .getSingleOrNull();
      if (latestCfg != null) {
        ws = latestCfg.windowStartMin;
        we = latestCfg.windowEndMin;
        rl = latestCfg.reminderLeadMin;
        hw = latestCfg.holidayWeekday;
        qw = latestCfg.quizWeekday;
      }
      await pauseProgram(settings.activeProgramId!);
    }

    final programId = await db.transaction(() async {
      final pid = await db.into(db.programs).insert(
            ProgramsCompanion.insert(
              name: name.trim(),
              quizLanguage: Value(quizLanguage),
              preferredMode: Value(preferredMode),
              createdAt: now,
            ),
          );

      await db.into(db.programConfigVersions).insert(
            ProgramConfigVersionsCompanion.insert(
              programId: pid,
              windowStartMin: ws,
              windowEndMin: we,
              reminderLeadMin: rl,
              holidayWeekday: hw,
              quizWeekday: qw,
              effectiveFromDate: today.toYmd(),
            ),
          );

      await db.into(db.programActivationPeriods).insert(
            ProgramActivationPeriodsCompanion.insert(
              programId: pid,
              activatedAt: now,
              activatedDate: today.toYmd(),
            ),
          );

      for (var i = 0; i < videos.length; i++) {
        final v = videos[i];
        await db.into(db.sources).insert(
              SourcesCompanion.insert(
                programId: pid,
                youtubeVideoId: v.youtubeVideoId,
                title: v.title,
                thumbnailUrl: v.thumbnailUrl,
                durationSec: v.durationSec,
                sortOrder: i,
              ),
            );
      }

      await db.updateSettings(
        AppSettingsCompanion(
          activeProgramId: Value(pid),
          onboardingCompleted: const Value(true),
        ),
      );
      return pid;
    });

    // Kick off ingestion lookahead in background without blocking creation.
    ingestionQueue.processLookahead(programId);
    await notificationCoordinator?.rescheduleRolling14Days();
    return programId;
  }

  Future<void> addVideosToProgram(
    int programId,
    List<VideoPreview> videos,
  ) async {
    final existing = await (db.select(db.sources)
          ..where((t) => t.programId.equals(programId)))
        .get();
    var nextOrder = existing.length;
    for (final v in videos) {
      await db.into(db.sources).insert(
            SourcesCompanion.insert(
              programId: programId,
              youtubeVideoId: v.youtubeVideoId,
              title: v.title,
              thumbnailUrl: v.thumbnailUrl,
              durationSec: v.durationSec,
              sortOrder: nextOrder++,
            ),
          );
    }
    await (db.update(db.programs)..where((t) => t.id.equals(programId)))
        .write(const ProgramsCompanion(status: Value('active')));
    ingestionQueue.processLookahead(programId);
  }

  Future<void> switchProgram(int targetProgramId) async {
    final settings = await db.getOrCreateSettings();
    if (settings.activeProgramId != null &&
        settings.activeProgramId != targetProgramId) {
      await pauseProgram(settings.activeProgramId!);
    }

    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    await (db.update(db.programs)..where((t) => t.id.equals(targetProgramId)))
        .write(const ProgramsCompanion(status: Value('active')));

    await db.into(db.programActivationPeriods).insert(
          ProgramActivationPeriodsCompanion.insert(
            programId: targetProgramId,
            activatedAt: now,
            activatedDate: today.toYmd(),
          ),
        );

    await db.updateSettings(
      AppSettingsCompanion(activeProgramId: Value(targetProgramId)),
    );
    await notificationCoordinator?.rescheduleRolling14Days();
  }

  Future<void> pauseProgram(int programId) async {
    final now = clock.now();
    final today = DateKey.fromDateTime(now);
    await (db.update(db.programs)..where((t) => t.id.equals(programId)))
        .write(const ProgramsCompanion(status: Value('paused')));

    final openSpan = await (db.select(db.programActivationPeriods)
          ..where(
            (t) => t.programId.equals(programId) & t.pausedDate.isNull(),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.id)])
          ..limit(1))
        .getSingleOrNull();
    if (openSpan != null) {
      await (db.update(db.programActivationPeriods)
            ..where((t) => t.id.equals(openSpan.id)))
          .write(
        ProgramActivationPeriodsCompanion(
          pausedAt: Value(now),
          pausedDate: Value(today.toYmd()),
        ),
      );
    }
    await notificationCoordinator?.rescheduleRolling14Days();
  }

  Future<void> deleteProgram(int programId) async {
    final settings = await db.getOrCreateSettings();
    await pdfStore.deleteProgramFiles(programId);
    await (db.delete(db.programs)..where((t) => t.id.equals(programId))).go();

    if (settings.activeProgramId == programId) {
      final remaining = await (db.select(db.programs)..limit(1)).getSingleOrNull();
      await db.updateSettings(
        AppSettingsCompanion(activeProgramId: Value(remaining?.id)),
      );
      if (remaining != null) {
        await switchProgram(remaining.id);
      }
    }
  }

  /// Updates schedule config for active program effective from TOMORROW.
  Future<void> updateScheduleTomorrow({
    required int programId,
    required int windowStartMin,
    required int windowEndMin,
    required int reminderLeadMin,
    required int holidayWeekday,
    required int quizWeekday,
  }) async {
    final tomorrow = DateKey.fromDateTime(clock.now()).addDays(1).toYmd();
    final existingTomorrow = await (db.select(db.programConfigVersions)
          ..where(
            (t) =>
                t.programId.equals(programId) &
                t.effectiveFromDate.equals(tomorrow),
          )
          ..limit(1))
        .getSingleOrNull();

    if (existingTomorrow != null) {
      await (db.update(db.programConfigVersions)
            ..where((t) => t.id.equals(existingTomorrow.id)))
          .write(
        ProgramConfigVersionsCompanion(
          windowStartMin: Value(windowStartMin),
          windowEndMin: Value(windowEndMin),
          reminderLeadMin: Value(reminderLeadMin),
          holidayWeekday: Value(holidayWeekday),
          quizWeekday: Value(quizWeekday),
        ),
      );
    } else {
      await db.into(db.programConfigVersions).insert(
            ProgramConfigVersionsCompanion.insert(
              programId: programId,
              windowStartMin: windowStartMin,
              windowEndMin: windowEndMin,
              reminderLeadMin: reminderLeadMin,
              holidayWeekday: holidayWeekday,
              quizWeekday: quizWeekday,
              effectiveFromDate: tomorrow,
            ),
          );
    }
    await notificationCoordinator?.rescheduleRolling14Days();
  }

  /// Imports a single PDF ebook from a local file path (replaces existing ebook).
  Future<ProgramDocument> importLocalEbook({
    required int programId,
    required String sourcePath,
    required String title,
  }) async {
    await _removeExistingEbook(programId);
    final localPath = await pdfStore.copyLocalFile(
      programId: programId,
      sourcePath: sourcePath,
    );
    final summary = await pdfExtractor.extractSummary(localPath);
    final id = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: 'ebook',
            origin: 'localFile',
            title: title,
            localPath: localPath,
            pageCount: Value(summary.pageCount),
            outlineJson: Value(summary.outlineJson),
            firstPageExcerpt: Value(summary.firstPageExcerpt),
            downloadStatus: const Value('ready'),
            createdAt: clock.now(),
          ),
        );
    return (db.select(db.programDocuments)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  /// Imports a single PDF ebook OR serialized PDFs from Google Drive URLs.
  Future<List<ProgramDocument>> importGoogleDriveUrls({
    required int programId,
    required String docRole, // 'ebook' | 'serialized'
    required List<String> urls,
  }) async {
    if (docRole == 'ebook') {
      await _removeExistingEbook(programId);
    }

    final imported = <ProgramDocument>[];
    var order = (await (db.select(db.programDocuments)
              ..where((t) => t.programId.equals(programId)))
            .get())
        .length;

    for (final raw in urls) {
      final parsed = GoogleDriveUrlParser.parse(raw);
      if (parsed.kind == GoogleDriveLinkKind.folder) {
        final folderItems = await driveClient.listPublicFolderPdfs(
          folderId: parsed.id,
          resourceKey: parsed.resourceKey,
        );
        for (final item in folderItems) {
          final doc = await _downloadAndStoreDriveFile(
            programId: programId,
            docRole: docRole,
            origin: 'googleDriveFolder',
            fileId: item.fileId,
            folderId: parsed.id,
            resourceKey: parsed.resourceKey,
            titleHint: item.title,
            sortOrder: order++,
          );
          imported.add(doc);
        }
      } else if (parsed.kind == GoogleDriveLinkKind.file) {
        final doc = await _downloadAndStoreDriveFile(
          programId: programId,
          docRole: docRole,
          origin: 'googleDriveFile',
          fileId: parsed.id,
          resourceKey: parsed.resourceKey,
          sortOrder: order++,
        );
        imported.add(doc);
      }
    }
    return imported;
  }

  Future<ProgramDocument> _downloadAndStoreDriveFile({
    required int programId,
    required String docRole,
    required String origin,
    required String fileId,
    String? folderId,
    String? resourceKey,
    String? titleHint,
    required int sortOrder,
  }) async {
    final dl = await driveClient.downloadPublicPdf(
      fileId: fileId,
      resourceKey: resourceKey,
    );
    final filename =
        titleHint != null && titleHint.isNotEmpty ? titleHint : dl.filename;
    final localPath = await pdfStore.saveBytes(
      programId: programId,
      filenameHint: filename,
      bytes: dl.bytes,
    );
    final summary = await pdfExtractor.extractSummary(localPath);
    final id = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: programId,
            docRole: docRole,
            origin: origin,
            remoteFileId: Value(fileId),
            remoteFolderId: Value(folderId),
            title: filename,
            localPath: localPath,
            pageCount: Value(summary.pageCount),
            outlineJson: Value(summary.outlineJson),
            firstPageExcerpt: Value(summary.firstPageExcerpt),
            downloadStatus: const Value('ready'),
            sortOrder: Value(sortOrder),
            createdAt: clock.now(),
          ),
        );
    return (db.select(db.programDocuments)..where((t) => t.id.equals(id)))
        .getSingle();
  }

  Future<void> _removeExistingEbook(int programId) async {
    final existing = await (db.select(db.programDocuments)
          ..where(
            (t) => t.programId.equals(programId) & t.docRole.equals('ebook'),
          ))
        .get();
    for (final doc in existing) {
      await pdfStore.deleteFileIfExists(doc.localPath);
      await (db.delete(db.programDocuments)..where((t) => t.id.equals(doc.id)))
          .go();
    }
  }

  Future<void> autoMatchDocuments(int programId) async {
    await pdfMatcher.matchSerializedDocuments(programId);
    await pdfMatcher.matchSingleEbook(programId);
  }
}

final programServiceProvider = Provider<ProgramService>((ref) {
  return ProgramService(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(clockNotifierProvider),
    driveClient: ref.watch(googleDriveClientProvider),
    pdfStore: ref.watch(localPdfStoreProvider),
    pdfExtractor: ref.watch(pdfTextExtractorProvider),
    pdfMatcher: ref.watch(pdfChunkMatcherProvider),
    ingestionQueue: ref.watch(ingestionQueueServiceProvider),
    notificationCoordinator: ref.watch(notificationCoordinatorProvider),
  );
});
