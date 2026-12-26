import 'dart:convert';

Map<String, Object?> cloudKeyFields() {
  return {
    'type': 'service_account',
    'project_id': 'voicerra-test',
    'client_email': 'transcriber@voicerra-test.iam.gserviceaccount.com',
    'client_id': '123456789012345678901',
    'private_key': [
      '-----BEGIN PRIVATE KEY-----',
      'Tk9UIEEgUkVBTCBLRVk=',
      '-----END PRIVATE KEY-----',
    ].join('\n'),
  };
}

String cloudKeyJson() => jsonEncode(cloudKeyFields());
