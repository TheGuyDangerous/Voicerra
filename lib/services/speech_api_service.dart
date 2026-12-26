import 'dart:convert';
import 'dart:io';

import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:voicerra/models/cloud_key.dart';
import 'package:voicerra/utils/wav.dart';

class SpeechApiService {
  static const String _url =
      'https://speech.googleapis.com/v1/speech:recognize';
  static const String _scope = 'https://www.googleapis.com/auth/cloud-platform';

  final http.Client? client;

  const SpeechApiService({this.client});

  Stream<String> transcribe(CloudKey key, File recording) async* {
    final client = this.client ?? await _connect(key);
    try {
      await for (final part in splitWav(recording)) {
        final response = await client.post(
          Uri.parse(_url),
          headers: {'Content-Type': 'application/json'},
          body: requestBody(part),
        );
        yield readTranscript(response);
      }
    } finally {
      client.close();
    }
  }

  Future<http.Client> _connect(CloudKey key) {
    return clientViaServiceAccount(
      ServiceAccountCredentials.fromJson(key.json),
      [_scope],
    );
  }

  static String requestBody(List<int> audio) {
    return jsonEncode({
      'config': {
        'languageCode': 'en-US',
        'model': 'default',
        'enableAutomaticPunctuation': true,
      },
      'audio': {'content': base64Encode(audio)},
    });
  }

  static String readTranscript(http.Response response) {
    final json =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    if (response.statusCode != 200) {
      final error = json['error'] as Map<String, dynamic>?;
      throw http.ClientException('${error?['message'] ?? 'Unknown error'}');
    }
    final results = json['results'] as List<dynamic>? ?? [];
    final lines = <String>[];
    for (final result in results.cast<Map<String, dynamic>>()) {
      final alternatives = result['alternatives'] as List<dynamic>? ?? [];
      if (alternatives.isEmpty) continue;
      final best = alternatives.first as Map<String, dynamic>;
      lines.add('${best['transcript'] ?? ''}'.trim());
    }
    return lines.join('\n');
  }
}
