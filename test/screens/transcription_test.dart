import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/services/speech_api_service.dart';

import '../helpers/app_driver.dart';
import '../helpers/cloud_key_json.dart';
import '../helpers/wav_bytes.dart';

void main() {
  late File recording;

  setUp(() {
    FlutterSecureStorage.setMockInitialValues({
      'google_cloud_service_account_json': cloudKeyJson(),
    });
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    recording = File('${folder.path}/Lecture.wav')
      ..writeAsBytesSync(wavBytes(100 * 2000, sampleRate: 1000));
  });

  Response say(String text) {
    final alternatives = [
      {'transcript': text},
    ];
    return Response(
      jsonEncode({
        'results': [
          {'alternatives': alternatives},
        ],
      }),
      200,
    );
  }

  Response refuse(String reason) {
    return Response(
      jsonEncode({
        'error': {'message': reason},
      }),
      403,
    );
  }

  Future<void> transcribe(WidgetTester tester, List<Response> answers) async {
    final client = MockClient((_) async => answers.removeAt(0));
    await pumpScreen(
      tester,
      TranscribeScreen(
        pickAudio: () async => recording,
        speech: SpeechApiService(client: client),
      ),
    );
    await tester.tap(find.text('Pick an audio file'));
    await pumpFiles(tester);
    expect(find.text('Pick an audio file'), findsOneWidget);
  }

  testWidgets('a long recording is transcribed part by part', (tester) async {
    await transcribe(tester, [say('First minute.'), say('Second minute.')]);

    expect(find.text('First minute.\nSecond minute.'), findsOneWidget);
  });

  testWidgets('an error keeps the text so far', (tester) async {
    await transcribe(tester, [say('First minute.'), refuse('No quota.')]);

    expect(
      find.text('First minute.\nTranscription failed. No quota.'),
      findsOneWidget,
    );
  });

  testWidgets('says that only WAV files can be read', (tester) async {
    recording.writeAsStringSync('ID3 and the rest of a song');

    await transcribe(tester, []);

    expect(find.textContaining('Only WAV files can be read'), findsOneWidget);
  });
}
