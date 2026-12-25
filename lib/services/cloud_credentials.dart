import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A Google Cloud service-account key that the user supplied at runtime.
///
/// Online transcription used to read a key bundled in the app's assets, which
/// shipped the private key inside every APK. The key is now pasted (or
/// imported) by the user in Settings and kept in [SecretStore].
///
/// [toString] never includes key material, so instances are safe to log.
class ServiceAccountKey {
  const ServiceAccountKey._({
    required this.clientEmail,
    required this.projectId,
    required this.json,
  });

  /// The service account's e-mail, e.g. `name@project.iam.gserviceaccount.com`.
  final String clientEmail;

  /// The Google Cloud project the key belongs to, if the JSON names one.
  final String? projectId;

  /// The key as compact JSON, ready for `ServiceAccount.fromString`.
  ///
  /// Contains the private key: never log or display it.
  final String json;

  /// Largest input accepted; real keys are about 2.3 KB.
  static const int maxLength = 64 * 1024;

  static const String _pemHeader = '-----BEGIN PRIVATE KEY-----';
  static const String _pemFooter = '-----END PRIVATE KEY-----';

  /// Parses and validates a service-account key file's contents.
  ///
  /// Checks the fields Google's auth library needs (`type`, `client_email`,
  /// `client_id`, `private_key`) so mistakes are reported when the key is
  /// saved rather than when a transcription fails.
  static ServiceAccountKeyResult parse(String input) {
    final text = input.trim();
    if (text.isEmpty) {
      return const InvalidServiceAccountKey(
        'Paste the contents of the key file.',
      );
    }
    if (text.length > maxLength) {
      return const InvalidServiceAccountKey(
        'That is too large to be a service-account key file.',
      );
    }

    final Object? decoded;
    try {
      decoded = jsonDecode(text);
    } on FormatException {
      return const InvalidServiceAccountKey(
        'That is not valid JSON. Paste the whole key file, including the braces.',
      );
    }
    if (decoded is! Map<String, Object?>) {
      return const InvalidServiceAccountKey(
        'The key file must be a JSON object.',
      );
    }

    final type = decoded['type'];
    if (type != 'service_account') {
      return InvalidServiceAccountKey(
        'This is not a service-account key (type is '
        '${type is String ? '"$type"' : 'missing'}). '
        'Create a JSON key for a service account in the Google Cloud console.',
      );
    }

    final clientEmail = _nonEmptyString(decoded['client_email']);
    if (clientEmail == null || !clientEmail.contains('@')) {
      return const InvalidServiceAccountKey(
        'The key is missing a valid "client_email".',
      );
    }
    if (_nonEmptyString(decoded['client_id']) == null) {
      return const InvalidServiceAccountKey('The key is missing "client_id".');
    }

    final privateKey = _nonEmptyString(decoded['private_key']);
    if (privateKey == null ||
        !privateKey.contains(_pemHeader) ||
        !privateKey.contains(_pemFooter)) {
      return const InvalidServiceAccountKey(
        'The key is missing a PEM "private_key".',
      );
    }

    return ValidServiceAccountKey(
      ServiceAccountKey._(
        clientEmail: clientEmail,
        projectId: _nonEmptyString(decoded['project_id']),
        json: jsonEncode(decoded),
      ),
    );
  }

  static String? _nonEmptyString(Object? value) =>
      value is String && value.trim().isNotEmpty ? value.trim() : null;

  @override
  String toString() =>
      'ServiceAccountKey($clientEmail${projectId == null ? '' : ', $projectId'})';
}

/// Result of [ServiceAccountKey.parse].
sealed class ServiceAccountKeyResult {
  const ServiceAccountKeyResult();
}

final class ValidServiceAccountKey extends ServiceAccountKeyResult {
  const ValidServiceAccountKey(this.key);

  final ServiceAccountKey key;
}

final class InvalidServiceAccountKey extends ServiceAccountKeyResult {
  const InvalidServiceAccountKey(this.message);

  /// A message that can be shown to the user. Never contains key material.
  final String message;
}

/// Minimal key-value store for secrets, so storage can be faked in tests.
abstract interface class SecretStore {
  Future<String?> read(String key);

  Future<void> write(String key, String value);

  Future<void> delete(String key);
}

/// [SecretStore] backed by the Android Keystore / iOS Keychain.
class SecureSecretStore implements SecretStore {
  const SecureSecretStore([this._storage = const FlutterSecureStorage()]);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// Loads and saves the Google Cloud credentials used for online transcription.
class CloudCredentialsRepository {
  const CloudCredentialsRepository({
    SecretStore store = const SecureSecretStore(),
  }) : _store = store;

  /// Storage key for the service-account JSON.
  static const String storageKey = 'google_cloud_service_account_json';

  final SecretStore _store;

  /// Returns the saved key, or `null` when none is configured.
  ///
  /// A stored value that no longer validates is treated as not configured.
  Future<ServiceAccountKey?> load() async {
    final raw = await _store.read(storageKey);
    if (raw == null || raw.isEmpty) return null;
    return switch (ServiceAccountKey.parse(raw)) {
      ValidServiceAccountKey(:final key) => key,
      InvalidServiceAccountKey() => null,
    };
  }

  /// Validates [input] and saves it when valid. Invalid input is not stored.
  Future<ServiceAccountKeyResult> save(String input) async {
    final result = ServiceAccountKey.parse(input);
    if (result is ValidServiceAccountKey) {
      await _store.write(storageKey, result.key.json);
    }
    return result;
  }

  /// Removes the saved key, turning online transcription off.
  Future<void> clear() => _store.delete(storageKey);
}
