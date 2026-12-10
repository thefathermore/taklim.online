import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class LocalPdfStore {
  Future<Directory> _programDir(int programId) async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, 'pdfs', '$programId'));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<String> saveBytes({
    required int programId,
    required String filenameHint,
    required Uint8List bytes,
  }) async {
    final dir = await _programDir(programId);
    final sanitized =
        filenameHint.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final target = File(p.join(dir.path, '${stamp}_$sanitized'));
    await target.writeAsBytes(bytes, flush: true);
    return target.path;
  }

  Future<String> copyLocalFile({
    required int programId,
    required String sourcePath,
  }) async {
    final src = File(sourcePath);
    final bytes = await src.readAsBytes();
    return saveBytes(
      programId: programId,
      filenameHint: p.basename(sourcePath),
      bytes: bytes,
    );
  }

  Future<void> deleteFileIfExists(String localPath) async {
    if (localPath.isEmpty) return;
    final file = File(localPath);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<void> deleteProgramFiles(int programId) async {
    final dir = await _programDir(programId);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
}

final localPdfStoreProvider = Provider<LocalPdfStore>((ref) => LocalPdfStore());
