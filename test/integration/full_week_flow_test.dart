import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/core/utils/date_key.dart';
import 'package:tiny_streak/features/demo/demo_seed_service.dart';
import 'package:tiny_streak/features/documents/application/pdf_chunk_matcher.dart';
import 'package:tiny_streak/features/documents/data/google_drive_client.dart';
import 'package:tiny_streak/features/documents/data/local_pdf_store.dart';
import 'package:tiny_streak/features/documents/data/pdf_text_extractor.dart';
import 'package:tiny_streak/features/ingestion/application/ingestion_queue_service.dart';
import 'package:tiny_streak/features/ingestion/application/weekly_quiz_generator.dart';
import 'package:tiny_streak/features/notes/data/lesson_note_repository.dart';
import 'package:tiny_streak/features/notifications/application/notification_coordinator.dart';
import 'package:tiny_streak/features/notifications/data/notification_scheduler.dart';
import 'package:tiny_streak/features/playback/application/player_coordinator.dart';
import 'package:tiny_streak/features/playback/data/external_lesson_player.dart';
import 'package:tiny_streak/features/playback/data/lesson_player.dart';
import 'package:tiny_streak/features/programs/application/program_service.dart';
import 'package:tiny_streak/features/programs/data/youtube_metadata_source.dart';
import 'package:tiny_streak/features/streak/models/streak_models.dart';
import 'package:tiny_streak/features/streak/streak_engine.dart';

class _SimPlayer implements LessonPlayer {
  _SimPlayer(this.mode);
  @override
  final PlaybackMode mode;
  final _ctrl = StreamController<PlaybackSnapshot>.broadcast();
  late PlaybackSnapshot _snap =
      PlaybackSnapshot(mode: mode, state: LessonPlaybackState.idle);

  @override
  PlaybackSnapshot get currentSnapshot => _snap;
  @override
  Stream<PlaybackSnapshot> get snapshotStream => _ctrl.stream;

  void finish() {
    _snap = PlaybackSnapshot(
      mode: mode,
      state: LessonPlaybackState.completed,
      positionInChunkSec: _snap.durationSec,
      durationSec: _snap.durationSec,
    );
    _ctrl.add(_snap);
  }

  @override
  Future<void> load(LessonPlaybackRequest request) async {
    _snap = PlaybackSnapshot(
      mode: mode,
      state: LessonPlaybackState.paused,
      durationSec: request.durationSec,
    );
    _ctrl.add(_snap);
  }

  @override
  Future<void> play() async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> seekRelative(int deltaSeconds) async {}
  @override
  Future<void> seekTo(int positionInChunkSec) async {}
  @override
  Future<void> setSpeed(double speed) async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> dispose() async => _ctrl.close();
}

class _FakeMeta implements YouTubeMetadataSource {
  @override
  Future<String?> fetchCaptionsTranscript(String videoId,
          {String? preferredLang}) async =>
      null;
  @override
  Future<ResolvedVideoList> resolvePlaylistUrl(String playlistUrl) async =>
      const ResolvedVideoList(items: [], skipped: []);
  @override
  Future<ResolvedVideoList> resolveVideoUrls(List<String> videoUrls) async =>
      const ResolvedVideoList(items: [], skipped: []);
}

class _FakeDrive implements GoogleDriveClient {
  @override
  Future<DownloadedDriveFile> downloadPublicPdf(
          {required String fileId, String? resourceKey}) async =>
      throw UnimplementedError();
  @override
  Future<List<DriveFolderItem>> listPublicFolderPdfs(
          {required String folderId, String? resourceKey}) async =>
      const [];
}

Future<StreakEvaluation> _evalNow(
  AppDatabase db,
  int programId,
  DateTime now,
) async {
  final configs = await (db.select(db.programConfigVersions)
        ..where((t) => t.programId.equals(programId)))
      .get();
  final spans = await (db.select(db.programActivationPeriods)
        ..where((t) => t.programId.equals(programId)))
      .get();
  final records = await (db.select(db.dayRecords)
        ..where((t) => t.programId.equals(programId)))
      .get();
  final chunks = await (db.select(db.chunks)
        ..where((t) => t.programId.equals(programId)))
      .get();

  return StreakEngine.evaluate(
    configVersions: configs
        .map(
          (c) => ProgramConfigSnapshot(
            windowStartMin: c.windowStartMin,
            windowEndMin: c.windowEndMin,
            reminderLeadMin: c.reminderLeadMin,
            holidayWeekday: c.holidayWeekday,
            quizWeekday: c.quizWeekday,
            effectiveFromDate: DateKey.fromYmd(c.effectiveFromDate),
          ),
        )
        .toList(),
    activationSpans: spans
        .map(
          (s) => ProgramActivationSpan(
            activatedAt: s.activatedAt,
            activatedDate: DateKey.fromYmd(s.activatedDate),
            pausedAt: s.pausedAt,
            pausedDate:
                s.pausedDate != null ? DateKey.fromYmd(s.pausedDate!) : null,
          ),
        )
        .toList(),
    completions: records
        .map(
          (r) => DayCompletionRecord(
            date: DateKey.fromYmd(r.dateYmd),
            listenedAt: r.listenedAt,
            quizAnsweredAt: r.quizAnsweredAt,
            score: r.score,
            totalQuestions: r.totalQuestions,
          ),
        )
        .toList(),
    totalChunksCount: chunks.length,
    nowLocal: now,
  );
}

void main() {
  test('Full week simulation with fake clock, fake AI, notes, PDF, and notifications',
      () async {
    final db = AppDatabase(NativeDatabase.memory());
    await db.getOrCreateSettings();

    // Start Monday 2026-12-07 at 05:00 (inside 04:30-07:00 window).
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 7, 5, 0));
    final fakeAi = DemoFakeAiProvider();
    final fakeScheduler = FakeNotificationScheduler();
    final notifCoord = NotificationCoordinator(
      db: db,
      scheduler: fakeScheduler,
      clock: clock,
    );

    final programService = ProgramService(
      db: db,
      clock: clock,
      driveClient: _FakeDrive(),
      pdfStore: LocalPdfStore(),
      pdfExtractor: PdfTextExtractor(),
      pdfMatcher: PdfChunkMatcher(db: db, aiProvider: fakeAi, clock: clock),
      ingestionQueue: IngestionQueueService(
        db: db,
        aiProvider: fakeAi,
        metadataSource: _FakeMeta(),
        clock: clock,
      ),
      notificationCoordinator: notifCoord,
    );

    final simListen = _SimPlayer(PlaybackMode.listen);
    final playerCoord = PlayerCoordinator(
      db: db,
      clock: clock,
      players: {
        PlaybackMode.listen: simListen,
        PlaybackMode.watch: _SimPlayer(PlaybackMode.watch),
        PlaybackMode.externalYoutube: ExternalYoutubeLessonPlayer(),
      },
      onLessonFinishedNotification: (_) => notifCoord.notifyLessonFinished(),
    );

    final noteRepo = LessonNoteRepository(db: db, clock: clock);
    final weeklyGen =
        WeeklyQuizGenerator(db: db, aiProvider: fakeAi, clock: clock);

    final progId = await programService.createProgram(
      name: 'Seerah Weekly Sim',
      quizLanguage: 'English',
      preferredMode: 'listen',
      videos: const [],
    );

    // Seed 10 chunks + questions + 1 PDF document linked to chunk 0.
    final srcId = await db.into(db.sources).insert(
          SourcesCompanion.insert(
            programId: progId,
            youtubeVideoId: 'sim_vid',
            title: 'Sim Video',
            thumbnailUrl: '',
            durationSec: 6000,
            sortOrder: 0,
            status: const Value('ready'),
          ),
        );
    final chunkIds = <int>[];
    for (var i = 0; i < 10; i++) {
      final cid = await db.into(db.chunks).insert(
            ChunksCompanion.insert(
              programId: progId,
              sourceId: srcId,
              chunkIndex: i,
              globalOrder: i,
              startSec: i * 600,
              endSec: (i + 1) * 600,
              title: 'Chunk ${i + 1}',
              keyPointsJson: jsonEncode(['Point A', 'Point B', 'Point C']),
            ),
          );
      chunkIds.add(cid);
      await db.into(db.questions).insert(
            QuestionsCompanion.insert(
              chunkId: Value(cid),
              questionText: 'Daily Q1 for Chunk ${i + 1}?',
              optionsJson: jsonEncode(['A', 'B', 'C', 'D']),
              correctIndex: 0,
              explanation: 'Exp',
              sortOrder: 0,
            ),
          );
    }

    final docId = await db.into(db.programDocuments).insert(
          ProgramDocumentsCompanion.insert(
            programId: progId,
            docRole: 'ebook',
            origin: 'localFile',
            title: 'Companion.pdf',
            localPath: '/tmp/companion.pdf',
            pageCount: const Value(20),
            downloadStatus: const Value('ready'),
            createdAt: clock.now(),
          ),
        );
    await db.into(db.chunkDocumentLinks).insert(
          ChunkDocumentLinksCompanion.insert(
            chunkId: chunkIds.first,
            documentId: docId,
            startPage: const Value(3),
            endPage: const Value(6),
            updatedAt: clock.now(),
          ),
        );

    await notifCoord.rescheduleRolling14Days();
    expect(fakeScheduler.scheduled, isNotEmpty);

    // --- DAY 1 (Mon 2026-12-07): Complete lesson + notes + quiz ---
    await playerCoord.loadChunk(
      programId: progId,
      chunkId: chunkIds[0],
      dateYmd: '2026-12-07',
    );
    simListen.finish();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(fakeScheduler.shownNow.length, 1);

    await noteRepo.saveQuillDelta(
      chunkId: chunkIds[0],
      programId: progId,
      deltaJson: '[{"insert":"Mon note\\n"}]',
      plainTextPreview: 'Mon note',
    );
    await noteRepo.saveFreehand(
      chunkId: chunkIds[0],
      programId: progId,
      data: const FreehandDrawingData(
        strokes: [
          FreehandStroke(
            points: [
              [10, 10],
              [20, 20],
            ],
            colorValue: 0xFFF59E0B,
            size: 4.0,
            isHighlighter: false,
          ),
        ],
      ),
    );
    final savedNote = await noteRepo.getNoteForChunk(chunkIds[0]);
    expect(savedNote?.plainTextPreview, 'Mon note');
    expect(savedNote?.strokesJson, contains('10.0'));

    await (db.update(db.dayRecords)
          ..where(
            (t) =>
                t.programId.equals(progId) & t.dateYmd.equals('2026-12-07'),
          ))
        .write(DayRecordsCompanion(quizAnsweredAt: Value(clock.now())));
    await notifCoord.cancelTodayReminder(const DateKey(2026, 12, 7));

    var eval = await _evalNow(db, progId, clock.now());
    expect(eval.currentStreak, 1);

    // --- DAY 2 (Tue 2026-12-08): Missed (advance past windowEnd) ---
    clock.setOverride(DateTime(2026, 12, 8, 8, 0));
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.currentStreak, 0);
    expect(eval.longestStreak, 1);
    expect(
      eval.entriesByDate[const DateKey(2026, 12, 8)]?.status,
      DayStatus.missed,
    );

    // --- DAYS 3-5 (Wed-Fri): Complete inside window + mid-week settings change ---
    for (final day in [9, 10, 11]) {
      clock.setOverride(DateTime(2026, 12, day, 5, 30));
      final ymd = DateKey(2026, 12, day).toYmd();
      await db.into(db.dayRecords).insert(
            DayRecordsCompanion.insert(
              programId: progId,
              dateYmd: ymd,
              listenedAt: Value(clock.now()),
              quizAnsweredAt: Value(clock.now().add(const Duration(minutes: 10))),
            ),
          );
      if (day == 9) {
        // Schedule change applies from tomorrow (Dec 10) only.
        await programService.updateScheduleTomorrow(
          programId: progId,
          windowStartMin: 270,
          windowEndMin: 450, // 07:30
          reminderLeadMin: 30,
          holidayWeekday: DateTime.sunday,
          quizWeekday: DateTime.saturday,
        );
      }
    }
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.currentStreak, 3);

    // --- DAY 6 (Sat 2026-12-12): Weekly Quiz ---
    clock.setOverride(DateTime(2026, 12, 12, 5, 30));
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.todayEntry?.kind, DayKind.weeklyQuiz);
    final wq = await weeklyGen.ensureWeeklyQuiz(
      programId: progId,
      quizDate: const DateKey(2026, 12, 12),
      coveredChunkIndices: eval.todayEntry!.weeklyQuizChunkIndices,
    );
    expect(wq, isNotNull);
    final wqQuestions = await (db.select(db.questions)
          ..where((t) => t.weeklyQuizId.equals(wq!.id)))
        .get();
    expect(wqQuestions.length, 5);

    await db.into(db.dayRecords).insert(
          DayRecordsCompanion.insert(
            programId: progId,
            dateYmd: '2026-12-12',
            weeklyQuizId: Value(wq!.id),
            quizAnsweredAt: Value(clock.now()),
            score: const Value(5),
            totalQuestions: const Value(5),
          ),
        );
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.currentStreak, 4);

    // --- DAY 7 (Sun 2026-12-13): Holiday ---
    clock.setOverride(DateTime(2026, 12, 13, 6, 0));
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.todayEntry?.kind, DayKind.holiday);
    expect(eval.currentStreak, 4);

    // Verify no notifications scheduled on Sunday holiday.
    await notifCoord.rescheduleRolling14Days();
    final sunStartId =
        NotificationCoordinator.startNotificationId(const DateKey(2026, 12, 13));
    expect(
      fakeScheduler.scheduled.where((n) => n.id == sunStartId),
      isEmpty,
    );

    // --- Pause before windowEnd & resume 5 days later ---
    clock.setOverride(DateTime(2026, 12, 14, 5, 0));
    await programService.pauseProgram(progId);
    clock.setOverride(DateTime(2026, 12, 19, 5, 0));
    await programService.switchProgram(progId);
    eval = await _evalNow(db, progId, clock.now());
    expect(eval.currentStreak, 4);

    await playerCoord.dispose();
    await db.close();
  });
}
