import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:voicerra/models/cloud_key.dart';

class CloudKeyService {
  static const String _storageKey = 'google_cloud_service_account_json';
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  const CloudKeyService();

  Future<CloudKey?> load() async {
    final json = await _storage.read(key: _storageKey);
    if (json == null) return null;
    try {
      return CloudKey.parse(json);
    } on FormatException {
      return null;
    }
  }

  Future<CloudKey> save(String input) async {
    final key = CloudKey.parse(input);
    await _storage.write(key: _storageKey, value: key.json);
    return key;
  }

  Future<void> clear() => _storage.delete(key: _storageKey);
}
