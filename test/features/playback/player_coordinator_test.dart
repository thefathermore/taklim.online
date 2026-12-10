import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/core/clock/clock.dart';
import 'package:tiny_streak/core/db/app_database.dart';
import 'package:tiny_streak/features/playback/application/player_coordinator.dart';
import 'package:tiny_streak/features/playback/data/external_lesson_player.dart';
import 'package:tiny_streak/features/playback/data/lesson_player.dart';

class _MockPlayer implements LessonPlayer {
  _MockPlayer(this.mode, {this.failOnLoad = false});

  @override
  final PlaybackMode mode;
  final bool failOnLoad;

  final _ctrl = StreamController<PlaybackSnapshot>.broadcast();
  late PlaybackSnapshot _snap = PlaybackSnapshot(
    mode: mode,
    state: LessonPlaybackState.idle,
  );
  bool loaded = false;

  @override
  PlaybackSnapshot get currentSnapshot => _snap;

  @override
  Stream<PlaybackSnapshot> get snapshotStream => _ctrl.stream;

  void emit(PlaybackSnapshot next) {
    _snap = next;
    if (!_ctrl.isClosed) _ctrl.add(next);
  }

  @override
  Future<void> load(LessonPlaybackRequest request) async {
    loaded = true;
    if (failOnLoad) {
      emit(
        PlaybackSnapshot(
          mode: mode,
          state: LessonPlaybackState.error,
          errorMessage: 'Simulated failure',
          isFatalModeFailure: true,
        ),
      );
    } else {
      emit(
        PlaybackSnapshot(
          mode: mode,
          state: LessonPlaybackState.paused,
          positionInChunkSec: request.initialPositionInChunkSec,
          durationSec: request.durationSec,
        ),
      );
    }
  }

  @override
  Future<void> play() async =>
      emit(_snap.copyWith(state: LessonPlaybackState.playing));

  @override
  Future<void> pause() async =>
      emit(_snap.copyWith(state: LessonPlaybackState.paused));

  @override
  Future<void> seekRelative(int deltaSeconds) async {}

  @override
  Future<void> seekTo(int positionInChunkSec) async =>
      emit(_snap.copyWith(positionInChunkSec: positionInChunkSec));

  @override
  Future<void> setSpeed(double speed) async =>
      emit(_snap.copyWith(speed: speed));

  @override
  Future<void> stop() async =>
      emit(_snap.copyWith(state: LessonPlaybackState.idle));

  @override
  Future<void> dispose() async => _ctrl.close();
}

Future<(int progId, int sourceId, int chunkId)> _seed(
  AppDatabase db, {
  String preferredMode = 'listen',
}) async {
  final progId = await db.into(db.programs).insert(
        ProgramsCompanion.insert(
          name: 'P',
          preferredMode: Value(preferredMode),
          createdAt: DateTime(2026, 12, 10, 5, 0),
        ),
      );
  final sourceId = await db.into(db.sources).insert(
        SourcesCompanion.insert(
          programId: progId,
          youtubeVideoId: 'vid12345678',
          title: 'S',
          thumbnailUrl: 'u',
          durationSec: 600,
          sortOrder: 0,
        ),
      );
  final chunkId = await db.into(db.chunks).insert(
        ChunksCompanion.insert(
          programId: progId,
          sourceId: sourceId,
          chunkIndex: 0,
          globalOrder: 0,
          startSec: 0,
          endSec: 600,
          title: 'Lesson 1',
          keyPointsJson: '["K1"]',
        ),
      );
  return (progId, sourceId, chunkId);
}

void main() {
  test('falls through Listen -> Watch -> External and remembers failed modes',
      () async {
    final db = AppDatabase(NativeDatabase.memory());
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 0));
    final listen = _MockPlayer(PlaybackMode.listen, failOnLoad: true);
    final watch = _MockPlayer(PlaybackMode.watch, failOnLoad: true);
    final ext = ExternalYoutubeLessonPlayer();

    final coord = PlayerCoordinator(
      db: db,
      clock: clock,
      players: {
        PlaybackMode.listen: listen,
        PlaybackMode.watch: watch,
        PlaybackMode.externalYoutube: ext,
      },
    );

    final (progId, sourceId, chunkId) = await _seed(db);
    await coord.loadChunk(
      programId: progId,
      chunkId: chunkId,
      dateYmd: '2026-12-10',
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(listen.loaded, isTrue);
    expect(watch.loaded, isTrue);
    expect(coord.activePlayer?.mode, PlaybackMode.externalYoutube);

    final src = await (db.select(db.sources)
          ..where((t) => t.id.equals(sourceId)))
        .getSingle();
    final failed = jsonDecode(src.failedModesJson) as List<dynamic>;
    expect(failed, containsAll(['listen', 'watch']));

    await coord.dispose();
    await db.close();
  });

  test('records listenedAt and fires notification on completion', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final clock = OverridableClock(initialNow: DateTime(2026, 12, 10, 5, 10));
    final listen = _MockPlayer(PlaybackMode.listen);
    final watch = _MockPlayer(PlaybackMode.watch);
    final ext = ExternalYoutubeLessonPlayer();
    var notified = false;

    final coord = PlayerCoordinator(
      db: db,
      clock: clock,
      players: {
        PlaybackMode.listen: listen,
        PlaybackMode.watch: watch,
        PlaybackMode.externalYoutube: ext,
      },
      onLessonFinishedNotification: (_) async => notified = true,
    );

    final (progId, _, chunkId) = await _seed(db);
    await coord.loadChunk(
      programId: progId,
      chunkId: chunkId,
      dateYmd: '2026-12-10',
    );

    listen.emit(
      const PlaybackSnapshot(
        mode: PlaybackMode.listen,
        state: LessonPlaybackState.completed,
        positionInChunkSec: 600,
        durationSec: 600,
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(notified, isTrue);
    final rec = await (db.select(db.dayRecords)
          ..where((t) => t.programId.equals(progId)))
        .getSingle();
    expect(rec.listenedAt, isNotNull);

    await coord.dispose();
    await db.close();
  });

  test('Mode 3 does not complete until external button was used', () async {
    final ext = ExternalYoutubeLessonPlayer();
    await ext.load(
      const LessonPlaybackRequest(
        chunkId: 1,
        youtubeVideoId: 'vid12345678',
        title: 'T',
        programName: 'P',
        thumbnailUrl: '',
        startSec: 0,
        endSec: 600,
      ),
    );

    ext.markFinishedByUser();
    expect(ext.currentSnapshot.state, isNot(LessonPlaybackState.completed));

    await ext.dispose();
  });
}
