import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:http/http.dart' as http;

class DriveFolderItem {
  const DriveFolderItem({
    required this.fileId,
    required this.title,
  });

  final String fileId;
  final String title;
}

class DownloadedDriveFile {
  const DownloadedDriveFile({
    required this.fileId,
    required this.filename,
    required this.bytes,
  });

  final String fileId;
  final String filename;
  final Uint8List bytes;
}

class DriveAccessException implements Exception {
  const DriveAccessException(this.message);
  final String message;

  @override
  String toString() => 'DriveAccessException: $message';
}

/// Interface for public (no-login) Google Drive file & folder access.
abstract class GoogleDriveClient {
  Future<DownloadedDriveFile> downloadPublicPdf({
    required String fileId,
    String? resourceKey,
  });

  Future<List<DriveFolderItem>> listPublicFolderPdfs({
    required String folderId,
    String? resourceKey,
  });
}

class HttpGoogleDriveClient implements GoogleDriveClient {
  HttpGoogleDriveClient([http.Client? httpClient])
      : _http = httpClient ?? http.Client();

  final http.Client _http;

  @override
  Future<DownloadedDriveFile> downloadPublicPdf({
    required String fileId,
    String? resourceKey,
  }) async {
    final rk = resourceKey != null && resourceKey.isNotEmpty
        ? '&resourcekey=$resourceKey'
        : '';
    final initialUrl = Uri.parse(
      'https://drive.google.com/uc?export=download&id=$fileId&confirm=t$rk',
    );

    var res = await _http.get(initialUrl);
    if (res.statusCode >= 400) {
      throw DriveAccessException(
        'Could not download Drive file ($fileId): HTTP ${res.statusCode}. Make sure sharing is set to "Anyone with the link".',
      );
    }

    // Handle virus-scan interstitial HTML page for larger PDFs.
    if (!_looksLikePdf(res.bodyBytes)) {
      final bodyStr = res.body;
      final confirmMatch = RegExp(r'confirm=([0-9A-Za-z_]+)').firstMatch(bodyStr);
      final uuidMatch = RegExp(r'uuid=([0-9A-Za-z_-]+)').firstMatch(bodyStr);
      if (confirmMatch != null) {
        final confirm = confirmMatch.group(1)!;
        final uuidPart =
            uuidMatch != null ? '&uuid=${uuidMatch.group(1)}' : '';
        final confirmUri = Uri.parse(
          'https://drive.usercontent.google.com/download?id=$fileId&export=download&confirm=$confirm$uuidPart$rk',
        );
        res = await _http.get(confirmUri);
      }
    }

    if (!_looksLikePdf(res.bodyBytes)) {
      throw DriveAccessException(
        'Drive file ($fileId) is not a readable public PDF. Ensure link sharing is "Anyone with the link".',
      );
    }

    final filename = _extractFilename(res.headers['content-disposition']) ??
        '$fileId.pdf';

    return DownloadedDriveFile(
      fileId: fileId,
      filename: filename,
      bytes: res.bodyBytes,
    );
  }

  @override
  Future<List<DriveFolderItem>> listPublicFolderPdfs({
    required String folderId,
    String? resourceKey,
  }) async {
    final rk = resourceKey != null && resourceKey.isNotEmpty
        ? '&resourcekey=$resourceKey'
        : '';
    final url = Uri.parse(
      'https://drive.google.com/embeddedfolderview?id=$folderId$rk#list',
    );
    final res = await _http.get(url);
    if (res.statusCode >= 400) {
      throw const DriveAccessException(
        'Could not open Google Drive folder. Ensure the folder is shared as "Anyone with the link" or paste individual file links instead.',
      );
    }

    final doc = html_parser.parse(res.body);
    final items = <DriveFolderItem>[];
    final seen = <String>{};

    for (final anchor in doc.querySelectorAll('a[href]')) {
      final href = anchor.attributes['href'] ?? '';
      final match = RegExp(r'/file/d/([a-zA-Z0-9_-]+)').firstMatch(href);
      if (match == null) continue;
      final id = match.group(1)!;
      if (!seen.add(id)) continue;

      final title = anchor.text.trim().isNotEmpty
          ? anchor.text.trim()
          : '$id.pdf';
      if (title.toLowerCase().endsWith('.pdf') ||
          !title.contains('.')) {
        items.add(DriveFolderItem(fileId: id, title: title));
      }
    }

    if (items.isEmpty) {
      throw const DriveAccessException(
        'No public PDFs found in this Drive folder. If the folder is private or empty, paste individual public Drive file links instead.',
      );
    }
    return items;
  }

  static bool _looksLikePdf(Uint8List bytes) {
    if (bytes.length < 4) return false;
    return bytes[0] == 0x25 && // %
        bytes[1] == 0x50 && // P
        bytes[2] == 0x44 && // D
        bytes[3] == 0x46; // F
  }

  static String? _extractFilename(String? disposition) {
    if (disposition == null) return null;
    final utf8Match =
        RegExp(r"filename\*=UTF-8''([^;\r\n]+)").firstMatch(disposition);
    if (utf8Match != null) {
      return Uri.decodeComponent(utf8Match.group(1)!).trim();
    }
    final basicMatch =
        RegExp(r'filename="?([^";\r\n]+)"?').firstMatch(disposition);
    return basicMatch?.group(1)?.trim();
  }
}

final googleDriveClientProvider = Provider<GoogleDriveClient>(
  (ref) => HttpGoogleDriveClient(),
);
