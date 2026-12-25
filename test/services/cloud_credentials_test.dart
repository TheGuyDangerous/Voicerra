import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/cloud_credentials.dart';

import '../helpers/fakes.dart';

String _encode(Map<String, Object?> json) => jsonEncode(json);

String _errorOf(ServiceAccountKeyResult result) => switch (result) {
  InvalidServiceAccountKey(:final message) => message,
  ValidServiceAccountKey() => fail('expected an invalid key'),
};

ServiceAccountKey _keyOf(ServiceAccountKeyResult result) => switch (result) {
  ValidServiceAccountKey(:final key) => key,
  InvalidServiceAccountKey(:final message) => fail('unexpected: $message'),
};

void main() {
  group('ServiceAccountKey.parse', () {
    test('accepts a service-account key and exposes non-secret fields', () {
      final key = _keyOf(
        ServiceAccountKey.parse(_encode(fakeServiceAccountJson())),
      );

      expect(
        key.clientEmail,
        'transcriber@voicerra-test.iam.gserviceaccount.com',
      );
      expect(key.projectId, 'voicerra-test');
      expect(jsonDecode(key.json), fakeServiceAccountJson());
    });

    test('ignores surrounding whitespace and pretty-printing', () {
      final pretty = const JsonEncoder.withIndent(
        '    ',
      ).convert(fakeServiceAccountJson());

      final key = _keyOf(ServiceAccountKey.parse('\n  $pretty \n'));

      expect(key.json, _encode(fakeServiceAccountJson()));
    });

    test('allows a key without project_id', () {
      final key = _keyOf(
        ServiceAccountKey.parse(
          _encode(fakeServiceAccountJson(projectId: null)),
        ),
      );

      expect(key.projectId, isNull);
    });

    test('rejects empty input', () {
      expect(_errorOf(ServiceAccountKey.parse('   ')), contains('Paste'));
    });

    test('rejects input that is not JSON', () {
      expect(
        _errorOf(ServiceAccountKey.parse('client_email=someone')),
        contains('not valid JSON'),
      );
    });

    test('rejects JSON that is not an object', () {
      expect(
        _errorOf(ServiceAccountKey.parse('["service_account"]')),
        contains('JSON object'),
      );
    });

    test('rejects other credential types, naming the type found', () {
      final message = _errorOf(
        ServiceAccountKey.parse(
          _encode(fakeServiceAccountJson(type: 'authorized_user')),
        ),
      );

      expect(message, contains('"authorized_user"'));
    });

    test('rejects a key without client_email', () {
      expect(
        _errorOf(
          ServiceAccountKey.parse(
            _encode(fakeServiceAccountJson(clientEmail: null)),
          ),
        ),
        contains('client_email'),
      );
    });

    test('rejects a client_email that is not an address', () {
      expect(
        _errorOf(
          ServiceAccountKey.parse(
            _encode(fakeServiceAccountJson(clientEmail: 'transcriber')),
          ),
        ),
        contains('client_email'),
      );
    });

    test('rejects a key without client_id', () {
      expect(
        _errorOf(
          ServiceAccountKey.parse(
            _encode(fakeServiceAccountJson(clientId: '  ')),
          ),
        ),
        contains('client_id'),
      );
    });

    test('rejects a private_key that is not PEM', () {
      expect(
        _errorOf(
          ServiceAccountKey.parse(
            _encode(fakeServiceAccountJson(privateKey: 'abc123')),
          ),
        ),
        contains('private_key'),
      );
    });

    test('rejects oversized input', () {
      final huge = 'x' * (ServiceAccountKey.maxLength + 1);

      expect(_errorOf(ServiceAccountKey.parse(huge)), contains('too large'));
    });

    test('error messages and toString never contain key material', () {
      final json = fakeServiceAccountJson();
      final privateKey = json['private_key']! as String;
      final key = _keyOf(ServiceAccountKey.parse(_encode(json)));
      final invalid = _errorOf(
        ServiceAccountKey.parse(_encode({...json, 'client_id': null})),
      );

      expect(key.toString(), isNot(contains('PRIVATE KEY')));
      expect(key.toString(), contains(key.clientEmail));
      expect(invalid, isNot(contains(privateKey.trim())));
    });
  });

  group('CloudCredentialsRepository', () {
    late InMemorySecretStore store;
    late CloudCredentialsRepository repository;

    setUp(() {
      store = InMemorySecretStore();
      repository = CloudCredentialsRepository(store: store);
    });

    test('load returns null when nothing is stored', () async {
      expect(await repository.load(), isNull);
    });

    test('save stores a valid key and load returns it', () async {
      final result = await repository.save(_encode(fakeServiceAccountJson()));

      expect(result, isA<ValidServiceAccountKey>());
      expect(
        store.values[CloudCredentialsRepository.storageKey],
        _encode(fakeServiceAccountJson()),
      );
      final loaded = await repository.load();
      expect(loaded?.clientEmail, _keyOf(result).clientEmail);
    });

    test('save does not store an invalid key', () async {
      final result = await repository.save('{"type": "service_account"}');

      expect(result, isA<InvalidServiceAccountKey>());
      expect(store.writes, 0);
      expect(await repository.load(), isNull);
    });

    test('an invalid key does not replace a saved one', () async {
      await repository.save(_encode(fakeServiceAccountJson()));

      await repository.save('not json');

      expect(await repository.load(), isNotNull);
    });

    test('a corrupted stored value counts as not configured', () async {
      store.values[CloudCredentialsRepository.storageKey] = '{broken';

      expect(await repository.load(), isNull);
    });

    test('clear removes the stored key', () async {
      await repository.save(_encode(fakeServiceAccountJson()));

      await repository.clear();

      expect(store.values, isEmpty);
      expect(await repository.load(), isNull);
    });
  });
}
