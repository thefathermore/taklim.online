import 'dart:async';

import 'package:url_launcher/url_launcher.dart';

import 'lesson_player.dart';

/// Mode 3 (Last resort): opens the YouTube app/web at the chunk's start time
/// and enables "I finished" only after the external button was tapped.
class ExternalYoutubeLessonPlayer implements LessonPlayer {
  final _controller = StreamController<PlaybackSnapshot>.broadcast();
  PlaybackSnapshot _snapshot = const PlaybackSnapshot(
    mode: PlaybackMode.externalYoutube,
    state: LessonPlaybackState.idle,
  );

  LessonPlaybackRequest? _request;

  @override
  PlaybackMode get mode => PlaybackMode.externalYoutube;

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
    _emit(
      PlaybackSnapshot(
        mode: PlaybackMode.externalYoutube,
        state: LessonPlaybackState.paused,
        positionInChunkSec: request.initialPositionInChunkSec,
        durationSec: request.durationSec,
        externalOpened: false,
      ),
    );
  }

  Future<bool> openInYouTube() async {
    final req = _request;
    if (req == null) return false;
    final url = Uri.parse(
      'https://www.youtube.com/watch?v=${req.youtubeVideoId}&t=${req.startSec}s',
    );
    final launched = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (launched) {
      _emit(_snapshot.copyWith(externalOpened: true));
    }
    return launched;
  }

  void markFinishedByUser() {
    if (!_snapshot.externalOpened) return;
    _emit(
      _snapshot.copyWith(
        state: LessonPlaybackState.completed,
        positionInChunkSec: _snapshot.durationSec,
      ),
    );
  }

  @override
  Future<void> play() async {
    await openInYouTube();
  }

  @override
  Future<void> pause() async {}

  @override
  Future<void> seekRelative(int deltaSeconds) async {}

  @override
  Future<void> seekTo(int positionInChunkSec) async {}

  @override
  Future<void> setSpeed(double speed) async {}

  @override
  Future<void> stop() async {
    _emit(_snapshot.copyWith(state: LessonPlaybackState.idle));
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }
}
