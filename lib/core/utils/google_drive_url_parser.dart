enum GoogleDriveLinkKind { file, folder, unknown }

class ParsedGoogleDriveLink {
  const ParsedGoogleDriveLink({
    required this.kind,
    required this.id,
    this.resourceKey,
  });

  final GoogleDriveLinkKind kind;
  final String id;
  final String? resourceKey;
}

/// Parses public Google Drive file and folder URLs.
class GoogleDriveUrlParser {
  GoogleDriveUrlParser._();

  static final RegExp _filePathRegex = RegExp(r'/file/d/([a-zA-Z0-9_-]+)');
  static final RegExp _folderPathRegex =
      RegExp(r'/drive/(?:u/\d+/)?folders/([a-zA-Z0-9_-]+)');

  static ParsedGoogleDriveLink parse(String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return const ParsedGoogleDriveLink(
        kind: GoogleDriveLinkKind.unknown,
        id: '',
      );
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null) {
      return const ParsedGoogleDriveLink(
        kind: GoogleDriveLinkKind.unknown,
        id: '',
      );
    }

    final resourceKey = uri.queryParameters['resourcekey'];

    final folderMatch = _folderPathRegex.firstMatch(uri.path);
    if (folderMatch != null) {
      return ParsedGoogleDriveLink(
        kind: GoogleDriveLinkKind.folder,
        id: folderMatch.group(1)!,
        resourceKey: resourceKey,
      );
    }

    final fileMatch = _filePathRegex.firstMatch(uri.path);
    if (fileMatch != null) {
      return ParsedGoogleDriveLink(
        kind: GoogleDriveLinkKind.file,
        id: fileMatch.group(1)!,
        resourceKey: resourceKey,
      );
    }

    final queryId = uri.queryParameters['id'];
    if (queryId != null && queryId.isNotEmpty && uri.host.contains('google')) {
      return ParsedGoogleDriveLink(
        kind: GoogleDriveLinkKind.file,
        id: queryId,
        resourceKey: resourceKey,
      );
    }

    return const ParsedGoogleDriveLink(
      kind: GoogleDriveLinkKind.unknown,
      id: '',
    );
  }
}
