import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/clock/clock.dart';
import '../../../core/constants.dart';
import '../../../core/db/app_database.dart';
import '../../notifications/application/notification_coordinator.dart';
import '../data/external_lesson_player.dart';
import '../data/lesson_player.dart';
import '../data/listen_lesson_player.dart';
import '../data/stream_resolver.dart';
import '../data/watch_lesson_player.dart';

typedef LessonCompletedCallback = Future<void> Function(
  LessonPlaybackRequest request,
);

/// Coordinates the 3-mode playback chain (Listen -> Watch -> Open in YouTube),
/// per-video failure memory, 5-second position persistence, and unified
/// completion + quiz-unlock rules.
class PlayerCoordinator {
  PlayerCoordinator({
    required this.db,
    required this.clock,
    required Map<PlaybackMode, LessonPlayer> players,
    this.onLessonFinishedNotification,
  }) : _players = players; // ignore: prefer_initializing_formals

  final AppDatabase db;
  final Clock clock;
  final Map<PlaybackMode, LessonPlayer> _players;
  final LessonCompletedCallback? onLessonFinishedNotification;

  final _snapshotController = StreamController<PlaybackSnapshot>.broadcast();
  Stream<PlaybackSnapshot> get snapshotStream => _snapshotController.stream;

  LessonPlayer? _activePlayer;
  LessonPlayer? get activePlayer => _activePlayer;
  PlaybackSnapshot get currentSnapshot =>
      _activePlayer?.currentSnapshot ??
      const PlaybackSnapshot(
        mode: PlaybackMode.listen,
        state: LessonPlaybackState.idle,
      );

  StreamSubscription<PlaybackSnapshot>? _playerSub;
  LessonPlaybackRequest? _activeRequest;
  int? _activeProgramId;
  int? _activeSourceId;
  String? _activeDateYmd;
  bool _isLibraryPlayback = false;
  int _lastSavedSec = -1;
  bool _completionRecorded = false;
  Future<void> _dbWriteQueue = Future.value();

  Future<void> _enqueueDbWrite(Future<void> Function() action) {
    _dbWriteQueue = _dbWriteQueue.then((_) => action()).catchError((_) {});
    return _dbWriteQueue;
  }

  Future<void> loadChunk({
    required int programId,
    required int chunkId,
    required String dateYmd,
    bool isLibraryPlayback = false,
    PlaybackMode? forceMode,
  }) async {
    final program = await (db.select(db.programs)
          ..where((t) => t.id.equals(programId)))
        .getSingle();
    final chunk = await (db.select(db.chunks)
          ..where((t) => t.id.equals(chunkId)))
        .getSingle();
    final source = await (db.select(db.sources)
          ..where((t) => t.id.equals(chunk.sourceId)))
        .getSingle();

    final dayRecord = await (db.select(db.dayRecords)
          ..where(
            (t) => t.programId.equals(programId) & t.dateYmd.equals(dateYmd),
          )
          ..limit(1))
        .getSingleOrNull();

    _activeProgramId = programId;
    _activeSourceId = source.id;
    _activeDateYmd = dateYmd;
    _isLibraryPlayback = isLibraryPlayback;
    _completionRecorded = false;
    _lastSavedSec = dayRecord?.playbackPositionSec ?? 0;

    final request = LessonPlaybackRequest(
      chunkId: chunk.id,
      youtubeVideoId: source.youtubeVideoId,
      title: chunk.title,
      programName: program.name,
      thumbnailUrl: source.thumbnailUrl,
      startSec: chunk.startSec,
      endSec: chunk.endSec,
      initialPositionInChunkSec: dayRecord?.playbackPositionSec ?? 0,
    );
    _activeRequest = request;

    final failedModes = (jsonDecode(source.failedModesJson) as List<dynamic>)
        .map((e) => e.toString())
        .toSet();

    final order = _buildModeOrder(
      preferred: forceMode ??
          (program.preferredMode == 'watch'
              ? PlaybackMode.watch
              : PlaybackMode.listen),
      failedModeNames: forceMode != null ? const {} : failedModes,
    );

    await _startMode(order.first, request, remainingFallbacks: order.skip(1).toList());
  }

  Future<void> switchMode(PlaybackMode targetMode) async {
    final req = _activeRequest;
    final progId = _activeProgramId;
    final dateYmd = _activeDateYmd;
    if (req == null || progId == null || dateYmd == null) return;

    final currentPos = currentSnapshot.positionInChunkSec;
    await _persistPosition(currentPos);
    await _activePlayer?.stop();

    await loadChunk(
      programId: progId,
      chunkId: req.chunkId,
      dateYmd: dateYmd,
      isLibraryPlayback: _isLibraryPlayback,
      forceMode: targetMode,
    );
  }

  Future<void> _startMode(
    PlaybackMode mode,
    LessonPlaybackRequest request, {
    required List<PlaybackMode> remainingFallbacks,
  }) async {
    await _playerSub?.cancel();
    await _activePlayer?.stop();

    final player = _players[mode]!;
    _activePlayer = player;

    _playerSub = player.snapshotStream.listen((snap) async {
      if (!_snapshotController.isClosed) {
        _snapshotController.add(snap);
      }

      if (snap.state == LessonPlaybackState.error &&
          snap.isFatalModeFailure &&
          remainingFallbacks.isNotEmpty) {
        await _recordFailedMode(mode);
        final nextMode = remainingFallbacks.first;
        await _startMode(
          nextMode,
          request,
          remainingFallbacks: remainingFallbacks.skip(1).toList(),
        );
        return;
      }

      // Persist playback position every 5 seconds or on pause.
      if ((snap.positionInChunkSec - _lastSavedSec).abs() >=
              AppConstants.positionSaveIntervalSec ||
          snap.state == LessonPlaybackState.paused) {
        await _persistPosition(snap.positionInChunkSec);
      }

      if (snap.state == LessonPlaybackState.completed && !_completionRecorded) {
        _completionRecorded = true;
        await _persistPosition(request.durationSec);
        await _markChunkListened(request);
      }
    });

    await player.load(request);
  }

  List<PlaybackMode> _buildModeOrder({
    required PlaybackMode preferred,
    required Set<String> failedModeNames,
  }) {
    final base = preferred == PlaybackMode.watch
        ? [
            PlaybackMode.watch,
            PlaybackMode.listen,
            PlaybackMode.externalYoutube,
          ]
        : [
            PlaybackMode.listen,
            PlaybackMode.watch,
            PlaybackMode.externalYoutube,
          ];

    final filtered = base
        .where((m) =>
            m == PlaybackMode.externalYoutube ||
            !failedModeNames.contains(m.name))
        .toList();
    return filtered.isEmpty ? [PlaybackMode.externalYoutube] : filtered;
  }

  Future<void> _recordFailedMode(PlaybackMode mode) async {
    final sourceId = _activeSourceId;
    if (sourceId == null || mode == PlaybackMode.externalYoutube) return;
    final src = await (db.select(db.sources)
          ..where((t) => t.id.equals(sourceId)))
        .getSingleOrNull();
    if (src == null) return;
    final current = (jsonDecode(src.failedModesJson) as List<dynamic>)
        .map((e) => e.toString())
        .toSet();
    current.add(mode.name);
    await (db.update(db.sources)..where((t) => t.id.equals(sourceId))).write(
      SourcesCompanion(failedModesJson: Value(jsonEncode(current.toList()))),
    );
  }

  Future<void> _persistPosition(int posSec) {
    final progId = _activeProgramId;
    final dateYmd = _activeDateYmd;
    final req = _activeRequest;
    if (progId == null || dateYmd == null || req == null) {
      return Future.value();
    }
    _lastSavedSec = posSec;

    return _enqueueDbWrite(() async {
      final existing = await (db.select(db.dayRecords)
            ..where(
              (t) => t.programId.equals(progId) & t.dateYmd.equals(dateYmd),
            )
            ..limit(1))
          .getSingleOrNull();

      if (existing == null) {
        await db.into(db.dayRecords).insert(
              DayRecordsCompanion.insert(
                programId: progId,
                dateYmd: dateYmd,
                assignedChunkId: Value(req.chunkId),
                playbackPositionSec: Value(posSec),
              ),
            );
      } else {
        await (db.update(db.dayRecords)
              ..where((t) => t.id.equals(existing.id)))
            .write(DayRecordsCompanion(playbackPositionSec: Value(posSec)));
      }
    });
  }

  Future<void> _markChunkListened(LessonPlaybackRequest request) async {
    if (_isLibraryPlayback) return;
    final progId = _activeProgramId;
    final dateYmd = _activeDateYmd;
    if (progId == null || dateYmd == null) return;

    final now = clock.now();
    await _enqueueDbWrite(() async {
      final existing = await (db.select(db.dayRecords)
            ..where(
              (t) => t.programId.equals(progId) & t.dateYmd.equals(dateYmd),
            )
            ..limit(1))
          .getSingleOrNull();

      if (existing == null) {
        await db.into(db.dayRecords).insert(
              DayRecordsCompanion.insert(
                programId: progId,
                dateYmd: dateYmd,
                assignedChunkId: Value(request.chunkId),
                playbackPositionSec: Value(request.durationSec),
                listenedAt: Value(now),
              ),
            );
      } else if (existing.listenedAt == null) {
        await (db.update(db.dayRecords)
              ..where((t) => t.id.equals(existing.id)))
            .write(
          DayRecordsCompanion(
            playbackPositionSec: Value(request.durationSec),
            listenedAt: Value(now),
          ),
        );
      }
    });

    await onLessonFinishedNotification?.call(request);
  }

  Future<void> play() => _activePlayer?.play() ?? Future.value();
  Future<void> pause() => _activePlayer?.pause() ?? Future.value();
  Future<void> seekRelative(int delta) =>
      _activePlayer?.seekRelative(delta) ?? Future.value();
  Future<void> seekTo(int sec) =>
      _activePlayer?.seekTo(sec) ?? Future.value();
  Future<void> setSpeed(double speed) =>
      _activePlayer?.setSpeed(speed) ?? Future.value();

  Future<void> openExternalYouTube() async {
    final active = _activePlayer;
    if (active is ExternalYoutubeLessonPlayer) {
      await active.openInYouTube();
    }
  }

  void markExternalFinished() {
    final active = _activePlayer;
    if (active is ExternalYoutubeLessonPlayer) {
      active.markFinishedByUser();
    }
  }

  Future<void> dispose() async {
    await _playerSub?.cancel();
    for (final p in _players.values) {
      await p.dispose();
    }
    await _snapshotController.close();
  }
}

final playerCoordinatorProvider = Provider<PlayerCoordinator>((ref) {
  final coordinator = PlayerCoordinator(
    db: ref.watch(appDatabaseProvider),
    clock: ref.watch(clockNotifierProvider),
    players: {
      PlaybackMode.listen: ListenLessonPlayer(
        streamResolver: ref.watch(streamResolverProvider),
      ),
      PlaybackMode.watch: WatchLessonPlayer(),
      PlaybackMode.externalYoutube: ExternalYoutubeLessonPlayer(),
    },
    onLessonFinishedNotification: (_) =>
        ref.read(notificationCoordinatorProvider).notifyLessonFinished(),
  );
  ref.onDispose(coordinator.dispose);
  return coordinator;
});
