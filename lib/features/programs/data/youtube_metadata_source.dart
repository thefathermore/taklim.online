import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import '../../../core/utils/youtube_url_parser.dart';

class VideoPreview {
  const VideoPreview({
    required this.youtubeVideoId,
    required this.title,
    required this.thumbnailUrl,
    required this.durationSec,
  });

  final String youtubeVideoId;
  final String title;
  final String thumbnailUrl;
  final int durationSec;
}

class SkippedVideoNotice {
  const SkippedVideoNotice({
    required this.input,
    required this.reason,
  });

  final String input;
  final String reason;
}

class ResolvedVideoList {
  const ResolvedVideoList({
    required this.items,
    required this.skipped,
  });

  final List<VideoPreview> items;
  final List<SkippedVideoNotice> skipped;
}

abstract class YouTubeMetadataSource {
  Future<ResolvedVideoList> resolvePlaylistUrl(String playlistUrl);
  Future<ResolvedVideoList> resolveVideoUrls(List<String> videoUrls);
  Future<String?> fetchCaptionsTranscript(
    String videoId, {
    String? preferredLang,
  });
}

class YoutubeExplodeMetadataSource implements YouTubeMetadataSource {
  YoutubeExplodeMetadataSource([YoutubeExplode? client])
      : _yt = client ?? YoutubeExplode();

  final YoutubeExplode _yt;

  @override
  Future<ResolvedVideoList> resolvePlaylistUrl(String playlistUrl) async {
    final playlistId = YouTubeUrlParser.extractPlaylistId(playlistUrl);
    if (playlistId == null) {
      return ResolvedVideoList(
        items: const [],
        skipped: [
          SkippedVideoNotice(
            input: playlistUrl,
            reason: 'Not a valid YouTube playlist URL.',
          ),
        ],
      );
    }

    final items = <VideoPreview>[];
    final skipped = <SkippedVideoNotice>[];

    await for (final video in _yt.playlists.getVideos(playlistId)) {
      if (video.isLive) {
        skipped.add(
          SkippedVideoNotice(
            input: video.title,
            reason: 'Live streams are not supported.',
          ),
        );
        continue;
      }
      final dur = video.duration;
      if (dur == null || dur.inSeconds <= 0) {
        skipped.add(
          SkippedVideoNotice(
            input: video.title.isEmpty ? video.id.value : video.title,
            reason: 'Video is unavailable or has no duration.',
          ),
        );
        continue;
      }
      items.add(
        VideoPreview(
          youtubeVideoId: video.id.value,
          title: video.title,
          thumbnailUrl: video.thumbnails.highResUrl,
          durationSec: dur.inSeconds,
        ),
      );
    }

    return ResolvedVideoList(items: items, skipped: skipped);
  }

  @override
  Future<ResolvedVideoList> resolveVideoUrls(List<String> videoUrls) async {
    final items = <VideoPreview>[];
    final skipped = <SkippedVideoNotice>[];

    for (final raw in videoUrls) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) continue;
      final id = YouTubeUrlParser.extractVideoId(trimmed);
      if (id == null) {
        skipped.add(
          SkippedVideoNotice(input: trimmed, reason: 'Invalid YouTube URL.'),
        );
        continue;
      }
      try {
        final video = await _yt.videos.get(id);
        if (video.isLive) {
          skipped.add(
            SkippedVideoNotice(
              input: video.title,
              reason: 'Live streams are not supported.',
            ),
          );
          continue;
        }
        final dur = video.duration;
        if (dur == null || dur.inSeconds <= 0) {
          skipped.add(
            SkippedVideoNotice(
              input: video.title.isEmpty ? id : video.title,
              reason: 'Video is private, removed, or has zero duration.',
            ),
          );
          continue;
        }
        items.add(
          VideoPreview(
            youtubeVideoId: video.id.value,
            title: video.title,
            thumbnailUrl: video.thumbnails.highResUrl,
            durationSec: dur.inSeconds,
          ),
        );
      } catch (e) {
        skipped.add(
          SkippedVideoNotice(
            input: trimmed,
            reason: 'Unavailable or private ($e).',
          ),
        );
      }
    }

    return ResolvedVideoList(items: items, skipped: skipped);
  }

  @override
  Future<String?> fetchCaptionsTranscript(
    String videoId, {
    String? preferredLang,
  }) async {
    try {
      final manifest = await _yt.videos.closedCaptions.getManifest(videoId);
      if (manifest.tracks.isEmpty) return null;

      ClosedCaptionTrackInfo? track;
      if (preferredLang != null &&
          preferredLang.isNotEmpty &&
          preferredLang != 'auto') {
        final lower = preferredLang.toLowerCase();
        for (final t in manifest.tracks) {
          if (t.language.code.toLowerCase().startsWith(lower) ||
              t.language.name.toLowerCase().contains(lower)) {
            track = t;
            break;
          }
        }
      }
      track ??= manifest.tracks.firstWhere(
        (t) => !t.isAutoGenerated,
        orElse: () => manifest.tracks.first,
      );

      final captions = await _yt.videos.closedCaptions.get(track);
      if (captions.captions.isEmpty) return null;

      final buffer = StringBuffer();
      for (final cap in captions.captions) {
        final sec = cap.offset.inSeconds;
        final mm = (sec ~/ 60).toString().padLeft(2, '0');
        final ss = (sec % 60).toString().padLeft(2, '0');
        final text = cap.text.replaceAll('\n', ' ').trim();
        if (text.isNotEmpty) {
          buffer.writeln('[$mm:$ss] $text');
        }
      }
      final result = buffer.toString().trim();
      return result.isEmpty ? null : result;
    } catch (_) {
      return null;
    }
  }
}

final youtubeMetadataSourceProvider = Provider<YouTubeMetadataSource>(
  (ref) => YoutubeExplodeMetadataSource(),
);
