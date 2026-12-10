import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class ResolvedAudioStream {
  const ResolvedAudioStream({
    required this.uri,
    required this.isLocalFile,
    this.mimeType,
  });

  final Uri uri;
  final bool isLocalFile;
  final String? mimeType;
}

class StreamResolutionException implements Exception {
  const StreamResolutionException(this.message);
  final String message;

  @override
  String toString() => 'StreamResolutionException: $message';
}

/// Resolves an audio-only stream for a YouTube video at play time.
/// URLs expire quickly, so implementations should cache only for the current
/// session.
abstract class StreamResolver {
  Future<ResolvedAudioStream> resolveAudioStream(String youtubeVideoId);
}

class YoutubeExplodeStreamResolver implements StreamResolver {
  YoutubeExplodeStreamResolver([YoutubeExplode? client])
      : _yt = client ?? YoutubeExplode();

  final YoutubeExplode _yt;
  final Map<String, ({ResolvedAudioStream stream, DateTime resolvedAt})>
      _sessionCache = {};

  @override
  Future<ResolvedAudioStream> resolveAudioStream(String youtubeVideoId) async {
    if (youtubeVideoId == 'demo_video_01') {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'demo', 'sample_lesson.wav'));
      if (!await file.exists()) {
        await file.parent.create(recursive: true);
        final bytes = await rootBundle.load('assets/demo/sample_lesson.wav');
        await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
      }
      return ResolvedAudioStream(
        uri: Uri.file(file.path),
        isLocalFile: true,
        mimeType: 'audio/wav',
      );
    }

    final cached = _sessionCache[youtubeVideoId];
    if (cached != null &&
        DateTime.now().difference(cached.resolvedAt) <
            const Duration(minutes: 25)) {
      return cached.stream;
    }

    Object? lastError;
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final manifest =
            await _yt.videos.streamsClient.getManifest(youtubeVideoId);
        final audioOnly = manifest.audioOnly.toList();
        if (audioOnly.isEmpty) {
          throw const StreamResolutionException('No audio-only streams found.');
        }

        // Prefer AAC / mp4a at moderate bitrate (96-160 kbps) for reliability.
        audioOnly.sort((a, b) {
          final aIsMp4 = a.container.name.toLowerCase() == 'mp4' ||
              a.codec.mimeType.contains('mp4a');
          final bIsMp4 = b.container.name.toLowerCase() == 'mp4' ||
              b.codec.mimeType.contains('mp4a');
          if (aIsMp4 != bIsMp4) return aIsMp4 ? -1 : 1;
          final aDiff = (a.bitrate.kiloBitsPerSecond - 128).abs();
          final bDiff = (b.bitrate.kiloBitsPerSecond - 128).abs();
          return aDiff.compareTo(bDiff);
        });

        final chosen = audioOnly.first;
        final resolved = ResolvedAudioStream(
          uri: chosen.url,
          isLocalFile: false,
          mimeType: chosen.codec.mimeType,
        );
        _sessionCache[youtubeVideoId] = (
          stream: resolved,
          resolvedAt: DateTime.now(),
        );
        return resolved;
      } catch (e) {
        lastError = e;
        if (attempt < 2) {
          await Future<void>.delayed(Duration(milliseconds: 400 * (attempt + 1)));
        }
      }
    }

    throw StreamResolutionException(
      'Failed to resolve audio stream for $youtubeVideoId: $lastError',
    );
  }
}

final streamResolverProvider = Provider<StreamResolver>(
  (ref) => YoutubeExplodeStreamResolver(),
);
