import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Programs,
    ProgramConfigVersions,
    ProgramActivationPeriods,
    Sources,
    Chunks,
    Questions,
    WeeklyQuizzes,
    DayRecords,
    IngestionJobs,
    AppSettings,
    ProgramDocuments,
    ChunkDocumentLinks,
    LessonNotes,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'tiny_streak_db');
  }

  /// Ensures the singleton [AppSettings] row exists and returns it.
  Future<AppSetting> getOrCreateSettings() async {
    final existing =
        await (select(appSettings)..where((t) => t.id.equals(1))).getSingleOrNull();
    if (existing != null) return existing;
    await into(appSettings).insert(
      AppSettingsCompanion.insert(id: const Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    return (select(appSettings)..where((t) => t.id.equals(1))).getSingle();
  }

  Stream<AppSetting?> watchSettings() {
    return (select(appSettings)..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  Future<void> updateSettings(AppSettingsCompanion companion) async {
    await getOrCreateSettings();
    await (update(appSettings)..where((t) => t.id.equals(1))).write(companion);
  }
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
