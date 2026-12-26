import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/cloud_key.dart';
import 'package:voicerra/services/speech_api_service.dart';
import 'package:voicerra/utils/transcription_error.dart';

import '../helpers/cloud_key_json.dart';

void main() {
  test('a damaged key is not blamed on the recording', () async {
    final key = CloudKey.parse(cloudKeyJson());
    final parts = const SpeechApiService().transcribe(key, File('Lecture.wav'));

    final error = await parts.first.then<Object>(
      (text) => text,
      onError: (Object error) => error,
    );

    expect(error, isA<FormatException>());
    expect(transcriptionError(error), contains('Check that the key'));
  });
}
