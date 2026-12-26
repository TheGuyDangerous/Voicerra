import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:voicerra/services/speech_api_service.dart';

void main() {
  Response answer(int status, Object body) {
    return Response.bytes(utf8.encode(jsonEncode(body)), status);
  }

  test('joins the best alternative of every result', () {
    final response = answer(200, {
      'results': [
        {
          'alternatives': [
            {'transcript': 'Namasté everyone.'},
            {'transcript': 'Not this one'},
          ],
        },
        {'alternatives': <Object>[]},
        {
          'alternatives': [
            {'transcript': ' Second line.'},
          ],
        },
      ],
    });

    expect(
      SpeechApiService.readTranscript(response),
      'Namasté everyone.\nSecond line.',
    );
  });

  test('silence gives an empty text', () {
    expect(SpeechApiService.readTranscript(answer(200, {})), isEmpty);
  });

  test('a refusal carries the message of Google', () {
    final response = answer(400, {
      'error': {'message': 'Sync input too long.'},
    });

    expect(
      () => SpeechApiService.readTranscript(response),
      throwsA(
        isA<ClientException>().having(
          (error) => error.message,
          'message',
          'Sync input too long.',
        ),
      ),
    );
  });

  test('the sample rate is left to the WAV header', () {
    final body = SpeechApiService.requestBody([1, 2, 3]);

    expect(body, isNot(contains('sampleRateHertz')));
    expect(body, contains('"content":"AQID"'));
  });
}
