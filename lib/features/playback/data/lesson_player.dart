enum PlaybackMode {
  listen,
  watch,
  externalYoutube,
}

enum LessonPlaybackState {
  idle,
  loading,
  playing,
  paused,
  completed,
  error,
}

class LessonPlaybackRequest {
  const LessonPlaybackRequest({
    required this.chunkId,
    required this.youtubeVideoId,
    required this.title,
    required this.programName,
    required this.thumbnailUrl,
    required this.startSec,
    required this.endSec,
    this.initialPositionInChunkSec = 0,
  });

  final int chunkId;
  final String youtubeVideoId;
  final String title;
  final String programName;
  final String thumbnailUrl;
  final int startSec;
  final int endSec;
  final int initialPositionInChunkSec;

  int get durationSec => (endSec - startSec).clamp(1, 3600);
}

class PlaybackSnapshot {
  const PlaybackSnapshot({
    required this.mode,
    required this.state,
    this.positionInChunkSec = 0,
    this.durationSec = 1,
    this.speed = 1.0,
    this.errorMessage,
    this.isFatalModeFailure = false,
    this.externalOpened = false,
    this.pausedByBackground = false,
  });

  final PlaybackMode mode;
  final LessonPlaybackState state;
  final int positionInChunkSec;
  final int durationSec;
  final double speed;
  final String? errorMessage;
  final bool isFatalModeFailure;
  final bool externalOpened;
  final bool pausedByBackground;

  PlaybackSnapshot copyWith({
    PlaybackMode? mode,
    LessonPlaybackState? state,
    int? positionInChunkSec,
    int? durationSec,
    double? speed,
    String? errorMessage,
    bool? isFatalModeFailure,
    bool? externalOpened,
    bool? pausedByBackground,
  }) {
    return PlaybackSnapshot(
      mode: mode ?? this.mode,
      state: state ?? this.state,
      positionInChunkSec: positionInChunkSec ?? this.positionInChunkSec,
      durationSec: durationSec ?? this.durationSec,
      speed: speed ?? this.speed,
      errorMessage: errorMessage,
      isFatalModeFailure: isFatalModeFailure ?? this.isFatalModeFailure,
      externalOpened: externalOpened ?? this.externalOpened,
      pausedByBackground: pausedByBackground ?? this.pausedByBackground,
    );
  }
}

/// Unified interface implemented by Mode 1 (Listen), Mode 2 (Watch), and Mode 3
/// (Open in YouTube).
abstract class LessonPlayer {
  PlaybackMode get mode;
  Stream<PlaybackSnapshot> get snapshotStream;
  PlaybackSnapshot get currentSnapshot;

  Future<void> load(LessonPlaybackRequest request);
  Future<void> play();
  Future<void> pause();
  Future<void> seekRelative(int deltaSeconds);
  Future<void> seekTo(int positionInChunkSec);
  Future<void> setSpeed(double speed);
  Future<void> stop();
  Future<void> dispose();
}
