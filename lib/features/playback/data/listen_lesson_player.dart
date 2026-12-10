import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

import 'lesson_player.dart';
import 'stream_resolver.dart';

/// AudioService handler bridging lock-screen/media-notification controls to
/// `just_audio`.
class TinyStreakAudioHandler extends BaseAudioHandler with SeekHandler {
  TinyStreakAudioHandler(this._player) {
    _player.playbackEventStream.listen(_broadcastState);
  }

  final AudioPlayer _player;

  void setCurrentMediaItem(LessonPlaybackRequest req) {
    mediaItem.add(
      MediaItem(
        id: '${req.chunkId}',
        album: req.programName,
        title: req.title,
        duration: Duration(seconds: req.durationSec),
        artUri: req.thumbnailUrl.isNotEmpty
            ? Uri.tryParse(req.thumbnailUrl)
            : null,
      ),
    );
  }

  void _broadcastState(PlaybackEvent event) {
    final playing = _player.playing;
    playbackState.add(
      playbackState.value.copyWith(
        controls: [
          MediaControl.rewind,
          if (playing) MediaControl.pause else MediaControl.play,
          MediaControl.fastForward,
        ],
        systemActions: const {
          MediaAction.seek,
          MediaAction.seekForward,
          MediaAction.seekBackward,
        },
        androidCompactActionIndices: const [0, 1, 2],
        processingState: switch (_player.processingState) {
          ProcessingState.idle => AudioProcessingState.idle,
          ProcessingState.loading => AudioProcessingState.loading,
          ProcessingState.buffering => AudioProcessingState.buffering,
          ProcessingState.ready => AudioProcessingState.ready,
          ProcessingState.completed => AudioProcessingState.completed,
        },
        playing: playing,
        updatePosition: _player.position,
        bufferedPosition: _player.bufferedPosition,
        speed: _player.speed,
      ),
    );
  }

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> rewind() async {
    final next = _player.position - const Duration(seconds: 15);
    await _player.seek(next < Duration.zero ? Duration.zero : next);
  }

  @override
  Future<void> fastForward() async {
    final dur = _player.duration;
    final next = _player.position + const Duration(seconds: 15);
    await _player.seek(dur != null && next > dur ? dur : next);
  }

  @override
  Future<void> stop() => _player.stop();
}

/// Mode 1 (Listen): background audio playback with screen off, lock-screen
/// controls, ClippingAudioSource for [startSec, endSec], headphone unplug &
/// audio-focus handling.
class ListenLessonPlayer implements LessonPlayer {
  ListenLessonPlayer({
    required StreamResolver streamResolver,
  }) : _resolver = streamResolver;

  final StreamResolver _resolver;
  final AudioPlayer _player = AudioPlayer();
  TinyStreakAudioHandler? _audioHandler;
  bool _audioServiceInitialized = false;

  final _controller = StreamController<PlaybackSnapshot>.broadcast();
  PlaybackSnapshot _snapshot = const PlaybackSnapshot(
    mode: PlaybackMode.listen,
    state: LessonPlaybackState.idle,
  );

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<void>? _noisySub;
  StreamSubscription<AudioInterruptionEvent>? _interruptionSub;

  @override
  PlaybackMode get mode => PlaybackMode.listen;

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

  Future<void> _ensureAudioSessionAndService() async {
    if (_audioServiceInitialized) return;
    _audioServiceInitialized = true;

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());

    _noisySub = session.becomingNoisyEventStream.listen((_) {
      pause();
    });
    _interruptionSub = session.interruptionEventStream.listen((event) {
      if (event.begin) {
        pause();
      }
    });

    try {
      _audioHandler = await AudioService.init(
        builder: () => TinyStreakAudioHandler(_player),
        config: const AudioServiceConfig(
          androidNotificationChannelId: 'online.taklim.tinystreak.audio',
          androidNotificationChannelName: 'Lesson Playback',
          androidNotificationOngoing: true,
          androidStopForegroundOnPause: true,
          rewindInterval: Duration(seconds: 15),
          fastForwardInterval: Duration(seconds: 15),
        ),
      );
    } catch (_) {
      // Fallback if AudioService was already initialized or running in test env.
      _audioHandler = null;
    }
  }

  @override
  Future<void> load(LessonPlaybackRequest request) async {
    _emit(
      PlaybackSnapshot(
        mode: PlaybackMode.listen,
        state: LessonPlaybackState.loading,
        positionInChunkSec: request.initialPositionInChunkSec,
        durationSec: request.durationSec,
        speed: _snapshot.speed,
      ),
    );

    try {
      await _ensureAudioSessionAndService();
      final resolved =
          await _resolver.resolveAudioStream(request.youtubeVideoId);

      _audioHandler?.setCurrentMediaItem(request);

      final baseSource = resolved.isLocalFile
          ? AudioSource.file(resolved.uri.toFilePath())
          : AudioSource.uri(resolved.uri);

      final clipped = ClippingAudioSource(
        start: Duration(seconds: request.startSec),
        end: Duration(seconds: request.endSec),
        child: baseSource,
      );

      await _player.setAudioSource(
        clipped,
        initialPosition: Duration(
          seconds: request.initialPositionInChunkSec
              .clamp(0, (request.durationSec - 1).clamp(0, request.durationSec)),
        ),
      );

      await _posSub?.cancel();
      await _stateSub?.cancel();

      _posSub = _player.positionStream.listen((pos) {
        final sec = pos.inSeconds.clamp(0, request.durationSec);
        if (sec != _snapshot.positionInChunkSec) {
          _emit(_snapshot.copyWith(positionInChunkSec: sec));
        }
      });

      _stateSub = _player.playerStateStream.listen((ps) {
        if (ps.processingState == ProcessingState.completed) {
          _emit(
            _snapshot.copyWith(
              state: LessonPlaybackState.completed,
              positionInChunkSec: request.durationSec,
            ),
          );
          return;
        }
        if (ps.processingState == ProcessingState.loading ||
            ps.processingState == ProcessingState.buffering) {
          _emit(_snapshot.copyWith(state: LessonPlaybackState.loading));
          return;
        }
        _emit(
          _snapshot.copyWith(
            state: ps.playing
                ? LessonPlaybackState.playing
                : LessonPlaybackState.paused,
          ),
        );
      });

      _emit(
        _snapshot.copyWith(
          state: LessonPlaybackState.paused,
          durationSec: request.durationSec,
        ),
      );
    } catch (e) {
      _emit(
        _snapshot.copyWith(
          state: LessonPlaybackState.error,
          errorMessage: 'Audio playback unavailable: $e',
          isFatalModeFailure: true,
        ),
      );
    }
  }

  @override
  Future<void> play() async {
    await (_audioHandler?.play() ?? _player.play());
  }

  @override
  Future<void> pause() async {
    await (_audioHandler?.pause() ?? _player.pause());
  }

  @override
  Future<void> seekRelative(int deltaSeconds) async {
    final target = (_snapshot.positionInChunkSec + deltaSeconds)
        .clamp(0, _snapshot.durationSec);
    await seekTo(target);
  }

  @override
  Future<void> seekTo(int positionInChunkSec) async {
    final clamped = positionInChunkSec.clamp(0, _snapshot.durationSec);
    await _player.seek(Duration(seconds: clamped));
    _emit(_snapshot.copyWith(positionInChunkSec: clamped));
  }

  @override
  Future<void> setSpeed(double speed) async {
    final clamped = speed.clamp(0.75, 2.0);
    await _player.setSpeed(clamped);
    _emit(_snapshot.copyWith(speed: clamped));
  }

  @override
  Future<void> stop() async {
    await _player.stop();
    _emit(_snapshot.copyWith(state: LessonPlaybackState.idle));
  }

  @override
  Future<void> dispose() async {
    await _posSub?.cancel();
    await _stateSub?.cancel();
    await _noisySub?.cancel();
    await _interruptionSub?.cancel();
    await _player.dispose();
    await _controller.close();
  }
}
