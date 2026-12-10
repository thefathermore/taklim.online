import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import 'lesson_player.dart';

/// Mode 2 (Watch): official YouTube IFrame Player with screen kept awake while
/// playing, pauses immediately on background/screen lock, and determines
/// completion strictly from reported video time reaching [endSec].
class WatchLessonPlayer
    with WidgetsBindingObserver
    implements LessonPlayer {
  YoutubePlayerController? _ytController;
  YoutubePlayerController? get youtubeController => _ytController;

  final _controller = StreamController<PlaybackSnapshot>.broadcast();
  PlaybackSnapshot _snapshot = const PlaybackSnapshot(
    mode: PlaybackMode.watch,
    state: LessonPlaybackState.idle,
  );

  LessonPlaybackRequest? _request;
  StreamSubscription<YoutubePlayerValue>? _valueSub;
  Timer? _pollTimer;
  bool _observerAttached = false;

  @override
  PlaybackMode get mode => PlaybackMode.watch;

  @override
  Stream<PlaybackSnapshot> get snapshotStream => _controller.stream;

  @override
  PlaybackSnapshot get currentSnapshot => _snapshot;

  void _emit(PlaybackSnapshot next) {
    _snapshot = next;
    if (!_controller.isClosed) {
      _controller.add(next);
    }
  }

  @override
  Future<void> load(LessonPlaybackRequest request) async {
    _request = request;
    if (!_observerAttached) {
      WidgetsBinding.instance.addObserver(this);
      _observerAttached = true;
    }

    await _cleanupController();

    _emit(
      PlaybackSnapshot(
        mode: PlaybackMode.watch,
        state: LessonPlaybackState.loading,
        positionInChunkSec: request.initialPositionInChunkSec,
        durationSec: request.durationSec,
        speed: _snapshot.speed,
      ),
    );

    final startAt =
        (request.startSec + request.initialPositionInChunkSec).toDouble();

    final controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        strictRelatedVideos: true,
      ),
      onWebResourceError: (err) {
        _emit(
          _snapshot.copyWith(
            state: LessonPlaybackState.error,
            errorMessage: 'YouTube embed error: ${err.description}',
            isFatalModeFailure: true,
          ),
        );
      },
    );
    _ytController = controller;

    await controller.cueVideoById(
      videoId: request.youtubeVideoId,
      startSeconds: startAt,
      endSeconds: request.endSec.toDouble(),
    );

    _valueSub = controller.listen((val) async {
      if (val.hasError) {
        await WakelockPlus.disable();
        _emit(
          _snapshot.copyWith(
            state: LessonPlaybackState.error,
            errorMessage: 'YouTube player error (${val.error.code}).',
            isFatalModeFailure: true,
          ),
        );
        return;
      }

      switch (val.playerState) {
        case PlayerState.playing:
          await WakelockPlus.enable();
          _emit(
            _snapshot.copyWith(
              state: LessonPlaybackState.playing,
              pausedByBackground: false,
            ),
          );
        case PlayerState.paused:
          await WakelockPlus.disable();
          if (_snapshot.state != LessonPlaybackState.completed) {
            _emit(_snapshot.copyWith(state: LessonPlaybackState.paused));
          }
        case PlayerState.ended:
          await WakelockPlus.disable();
          _emit(
            _snapshot.copyWith(
              state: LessonPlaybackState.completed,
              positionInChunkSec: request.durationSec,
            ),
          );
        case PlayerState.buffering:
          _emit(_snapshot.copyWith(state: LessonPlaybackState.loading));
        case PlayerState.unStarted:
        case PlayerState.cued:
        case PlayerState.unknown:
          break;
      }
    });

    // Poll video time strictly from the player (never wall-clock time).
    _pollTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      final c = _ytController;
      final req = _request;
      if (c == null || req == null) return;
      if (_snapshot.state != LessonPlaybackState.playing) return;
      try {
        final currentSec = await c.currentTime;
        final inChunk =
            (currentSec.floor() - req.startSec).clamp(0, req.durationSec);
        if (currentSec >= req.endSec - 1) {
          await c.pauseVideo();
          await WakelockPlus.disable();
          _emit(
            _snapshot.copyWith(
              state: LessonPlaybackState.completed,
              positionInChunkSec: req.durationSec,
            ),
          );
        } else if (inChunk != _snapshot.positionInChunkSec) {
          _emit(_snapshot.copyWith(positionInChunkSec: inChunk));
        }
      } catch (_) {}
    });

    _emit(_snapshot.copyWith(state: LessonPlaybackState.paused));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (_snapshot.state == LessonPlaybackState.playing) {
        pause();
        _emit(_snapshot.copyWith(pausedByBackground: true));
      }
    }
  }

  @override
  Future<void> play() async {
    _emit(_snapshot.copyWith(pausedByBackground: false));
    await _ytController?.playVideo();
  }

  @override
  Future<void> pause() async {
    await WakelockPlus.disable();
    await _ytController?.pauseVideo();
  }

  @override
  Future<void> seekRelative(int deltaSeconds) async {
    final target = (_snapshot.positionInChunkSec + deltaSeconds)
        .clamp(0, _snapshot.durationSec);
    await seekTo(target);
  }

  @override
  Future<void> seekTo(int positionInChunkSec) async {
    final req = _request;
    if (req == null) return;
    final clamped = positionInChunkSec.clamp(0, req.durationSec);
    await _ytController?.seekTo(
      seconds: (req.startSec + clamped).toDouble(),
      allowSeekAhead: true,
    );
    _emit(_snapshot.copyWith(positionInChunkSec: clamped));
  }

  @override
  Future<void> setSpeed(double speed) async {
    final clamped = speed.clamp(0.75, 2.0);
    await _ytController?.setPlaybackRate(clamped);
    _emit(_snapshot.copyWith(speed: clamped));
  }

  @override
  Future<void> stop() async {
    await WakelockPlus.disable();
    await _ytController?.stopVideo();
    _emit(_snapshot.copyWith(state: LessonPlaybackState.idle));
  }

  Future<void> _cleanupController() async {
    _pollTimer?.cancel();
    _pollTimer = null;
    await _valueSub?.cancel();
    _valueSub = null;
    await _ytController?.close();
    _ytController = null;
    await WakelockPlus.disable();
  }

  @override
  Future<void> dispose() async {
    if (_observerAttached) {
      WidgetsBinding.instance.removeObserver(this);
      _observerAttached = false;
    }
    await _cleanupController();
    await _controller.close();
  }
}
