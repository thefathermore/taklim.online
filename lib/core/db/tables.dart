import 'package:drift/drift.dart';

class Programs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get quizLanguage => text().withDefault(const Constant('auto'))();
  TextColumn get preferredMode =>
      text().withDefault(const Constant('listen'))(); // 'listen' | 'watch'
  IntColumn get freezeTokens => integer().withDefault(const Constant(0))();
  TextColumn get status => text()
      .withDefault(const Constant('active'))(); // active | paused | completed
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
}

class ProgramConfigVersions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  IntColumn get windowStartMin => integer()();
  IntColumn get windowEndMin => integer()();
  IntColumn get reminderLeadMin => integer()();
  IntColumn get holidayWeekday => integer()(); // 1=Mon .. 7=Sun
  IntColumn get quizWeekday => integer()(); // 1=Mon .. 7=Sun
  TextColumn get effectiveFromDate => text()(); // YYYY-MM-DD
}

class ProgramActivationPeriods extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get activatedAt => dateTime()();
  TextColumn get activatedDate => text()(); // YYYY-MM-DD
  DateTimeColumn get pausedAt => dateTime().nullable()();
  TextColumn get pausedDate => text().nullable()(); // YYYY-MM-DD
}

class Sources extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  TextColumn get youtubeVideoId => text()();
  TextColumn get title => text()();
  TextColumn get thumbnailUrl => text()();
  IntColumn get durationSec => integer()();
  IntColumn get sortOrder => integer()();
  TextColumn get failedModesJson =>
      text().withDefault(const Constant('[]'))();
  TextColumn get manualTranscript => text().nullable()();
  TextColumn get status => text().withDefault(
        const Constant('pending'),
      )(); // pending | ready | needsManualTranscript | skipped | error
  TextColumn get statusMessage => text().nullable()();
}

class Chunks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  IntColumn get sourceId =>
      integer().references(Sources, #id, onDelete: KeyAction.cascade)();
  IntColumn get chunkIndex => integer()();
  IntColumn get globalOrder => integer()();
  IntColumn get startSec => integer()();
  IntColumn get endSec => integer()();
  TextColumn get title => text()();
  TextColumn get keyPointsJson => text()(); // JSON string list
  TextColumn get status => text().withDefault(const Constant('ready'))();
}

class Questions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chunkId => integer()
      .nullable()
      .references(Chunks, #id, onDelete: KeyAction.cascade)();
  IntColumn get weeklyQuizId => integer()
      .nullable()
      .references(WeeklyQuizzes, #id, onDelete: KeyAction.cascade)();
  TextColumn get questionText => text()();
  TextColumn get optionsJson => text()(); // JSON list of 4 options
  IntColumn get correctIndex => integer()();
  TextColumn get explanation => text()();
  IntColumn get sortOrder => integer()();
}

@DataClassName('WeeklyQuiz')
class WeeklyQuizzes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  TextColumn get quizDate => text()(); // YYYY-MM-DD
  TextColumn get coveredChunkIdsJson => text()(); // JSON int list
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime()();
}

class DayRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  TextColumn get dateYmd => text()(); // YYYY-MM-DD
  IntColumn get assignedChunkId => integer()
      .nullable()
      .references(Chunks, #id, onDelete: KeyAction.setNull)();
  IntColumn get weeklyQuizId => integer()
      .nullable()
      .references(WeeklyQuizzes, #id, onDelete: KeyAction.setNull)();
  IntColumn get playbackPositionSec =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get listenedAt => dateTime().nullable()();
  DateTimeColumn get quizAnsweredAt => dateTime().nullable()();
  TextColumn get answersJson => text().nullable()();
  IntColumn get score => integer().nullable()();
  IntColumn get totalQuestions => integer().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {programId, dateYmd},
      ];
}

class IngestionJobs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  IntColumn get sourceId => integer()
      .nullable()
      .references(Sources, #id, onDelete: KeyAction.cascade)();
  TextColumn get weeklyQuizDate => text().nullable()();
  TextColumn get jobType => text()(); // videoChunking | fallbackQuiz | weeklyQuiz
  TextColumn get status => text().withDefault(
        const Constant('queued'),
      )(); // queued | running | done | failed | rateLimited | needsManualTranscript
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextRetryAt => dateTime().nullable()();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
}

class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();
  TextColumn get themeMode =>
      text().withDefault(const Constant('system'))(); // system | light | dark
  IntColumn get activeProgramId => integer().nullable()();
  IntColumn get dailyVideoSecondsUsed =>
      integer().withDefault(const Constant(0))();
  TextColumn get dailyVideoSecondsDate => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class ProgramDocuments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  TextColumn get docRole => text()(); // ebook | serialized
  TextColumn get origin =>
      text()(); // localFile | googleDriveFile | googleDriveFolder
  TextColumn get remoteFileId => text().nullable()();
  TextColumn get remoteFolderId => text().nullable()();
  TextColumn get title => text()();
  TextColumn get localPath => text()();
  IntColumn get pageCount => integer().withDefault(const Constant(0))();
  TextColumn get outlineJson => text().nullable()();
  TextColumn get firstPageExcerpt => text().nullable()();
  TextColumn get downloadStatus => text()
      .withDefault(const Constant('pending'))(); // pending | downloading | ready | failed
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
}

class ChunkDocumentLinks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chunkId =>
      integer().references(Chunks, #id, onDelete: KeyAction.cascade)();
  IntColumn get documentId => integer()
      .references(ProgramDocuments, #id, onDelete: KeyAction.cascade)();
  IntColumn get startPage => integer().nullable()();
  IntColumn get endPage => integer().nullable()();
  TextColumn get matchMethod =>
      text().withDefault(const Constant('manual'))(); // deterministic | ai | manual
  RealColumn get confidence => real().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
}

class LessonNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chunkId =>
      integer().unique().references(Chunks, #id, onDelete: KeyAction.cascade)();
  IntColumn get programId =>
      integer().references(Programs, #id, onDelete: KeyAction.cascade)();
  TextColumn get quillDeltaJson => text().nullable()();
  TextColumn get strokesJson => text().nullable()();
  TextColumn get plainTextPreview => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
}
