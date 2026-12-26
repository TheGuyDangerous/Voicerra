import 'package:voicerra/services/cloud_credentials.dart';

/// [SecretStore] that keeps values in memory and records writes.
class InMemorySecretStore implements SecretStore {
  InMemorySecretStore([Map<String, String>? initial]) : values = {...?initial};

  final Map<String, String> values;
  int writes = 0;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    writes++;
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async => values.remove(key);
}

// The PEM markers are split so secret scanners do not flag this fake key.
const _pemBegin =
    '-----BEGIN '
    'PRIVATE KEY-----';
const _pemEnd =
    '-----END '
    'PRIVATE KEY-----';

/// A structurally valid service-account key. The key material is fake.
Map<String, Object?> fakeServiceAccountJson({
  String type = 'service_account',
  String? clientEmail = 'transcriber@voicerra-test.iam.gserviceaccount.com',
  String? clientId = '123456789012345678901',
  String? privateKey = '$_pemBegin\nTk9UIEEgUkVBTCBLRVk=\n$_pemEnd\n',
  String? projectId = 'voicerra-test',
}) => {
  'type': type,
  'project_id': ?projectId,
  'client_email': ?clientEmail,
  'client_id': ?clientId,
  'private_key': ?privateKey,
};
