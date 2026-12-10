import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Interface for storing sensitive user credentials (e.g. Gemini API key).
abstract class SecureKeyStore {
  Future<String?> readGeminiApiKey();
  Future<void> writeGeminiApiKey(String apiKey);
  Future<void> deleteGeminiApiKey();
}

class FlutterSecureKeyStore implements SecureKeyStore {
  FlutterSecureKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  static const _geminiKeyName = 'tiny_streak_gemini_api_key';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> readGeminiApiKey() => _storage.read(key: _geminiKeyName);

  @override
  Future<void> writeGeminiApiKey(String apiKey) =>
      _storage.write(key: _geminiKeyName, value: apiKey.trim());

  @override
  Future<void> deleteGeminiApiKey() => _storage.delete(key: _geminiKeyName);
}

class InMemoryKeyStore implements SecureKeyStore {
  String? _key;

  @override
  Future<String?> readGeminiApiKey() async => _key;

  @override
  Future<void> writeGeminiApiKey(String apiKey) async {
    _key = apiKey.trim();
  }

  @override
  Future<void> deleteGeminiApiKey() async {
    _key = null;
  }
}

final secureKeyStoreProvider = Provider<SecureKeyStore>(
  (ref) => FlutterSecureKeyStore(),
);
