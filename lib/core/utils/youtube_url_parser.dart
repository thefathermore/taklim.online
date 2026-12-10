/// Parses YouTube playlist and video URLs/IDs.
class YouTubeUrlParser {
  YouTubeUrlParser._();

  static final RegExp _videoIdPattern = RegExp(r'^[a-zA-Z0-9_-]{11}$');

  static String? extractPlaylistId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return null;
    final listParam = uri.queryParameters['list'];
    if (listParam != null && listParam.isNotEmpty) {
      return listParam;
    }
    return null;
  }

  static String? extractVideoId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    if (_videoIdPattern.hasMatch(trimmed)) return trimmed;

    final uri = Uri.tryParse(trimmed);
    if (uri == null) return null;

    if (uri.host.contains('youtu.be') && uri.pathSegments.isNotEmpty) {
      final candidate = uri.pathSegments.first;
      if (_videoIdPattern.hasMatch(candidate)) return candidate;
    }

    final v = uri.queryParameters['v'];
    if (v != null && _videoIdPattern.hasMatch(v)) return v;

    if (uri.pathSegments.length >= 2) {
      final first = uri.pathSegments[0];
      final second = uri.pathSegments[1];
      if ((first == 'embed' || first == 'shorts' || first == 'live') &&
          _videoIdPattern.hasMatch(second)) {
        return second;
      }
    }
    return null;
  }

  static bool isPlaylistUrl(String input) => extractPlaylistId(input) != null;
}
