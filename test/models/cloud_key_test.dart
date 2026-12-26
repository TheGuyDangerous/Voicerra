import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/cloud_key.dart';

import '../helpers/cloud_key_json.dart';

void main() {
  String errorOf(String input) {
    try {
      CloudKey.parse(input);
    } on FormatException catch (error) {
      return error.message;
    }
    fail('the key was accepted');
  }

  String errorWith(Map<String, Object?> changes) {
    return errorOf(jsonEncode({...cloudKeyFields(), ...changes}));
  }

  test('accepts a key file and reads the account and the project', () {
    final key = CloudKey.parse('\n  ${cloudKeyJson()} \n');

    expect(
      key.clientEmail,
      'transcriber@voicerra-test.iam.gserviceaccount.com',
    );
    expect(key.projectId, 'voicerra-test');
    expect(key.json, cloudKeyJson());
  });

  test('accepts a key without a project', () {
    final fields = cloudKeyFields()..remove('project_id');

    expect(CloudKey.parse(jsonEncode(fields)).projectId, isNull);
  });

  test('says what is wrong with other input', () {
    expect(errorOf('   '), contains('Paste'));
    expect(errorOf('client_email=someone'), contains('not valid JSON'));
    expect(errorOf('["service_account"]'), contains('not valid JSON'));
    expect(errorOf('x' * (CloudKey.maxLength + 1)), contains('too large'));
  });

  test('names the field that is missing or wrong', () {
    expect(
      errorWith({'type': 'authorized_user'}),
      contains('not a service-account key'),
    );
    expect(errorWith({'client_email': null}), contains('client_email'));
    expect(errorWith({'client_email': 'someone'}), contains('client_email'));
    expect(errorWith({'client_id': '  '}), contains('client_id'));
    expect(errorWith({'private_key': 'abc123'}), contains('private_key'));
  });

  test('never repeats the private key in an error', () {
    expect(errorWith({'client_id': null}), isNot(contains('PRIVATE KEY')));
  });
}
