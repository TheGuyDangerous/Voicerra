import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';
import 'package:voicerra/widgets/transcribe/recording_picker.dart';

import '../helpers/app_driver.dart';
import '../helpers/cloud_key_json.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  testWidgets('without a key it is off, a saved key turns it on', (
    tester,
  ) async {
    await pumpScreen(tester, const TranscribeScreen());
    expect(find.text('Online transcription is off'), findsOneWidget);

    await tester.tap(find.text('Add key'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), cloudKeyJson());
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('Online transcription is off'), findsNothing);
    expect(find.text('Pick an audio file'), findsOneWidget);
    expect(find.text('Pick a recording'), findsOneWidget);
  });

  testWidgets('cancelling the file picker changes nothing', (tester) async {
    await const CloudKeyService().save(cloudKeyJson());
    int picks = 0;
    Future<List<int>?> cancel() async {
      picks++;
      return null;
    }

    await pumpScreen(tester, TranscribeScreen(pickAudio: cancel));
    await tester.tap(find.text('Pick an audio file'));
    await tester.pumpAndSettle();

    expect(picks, 1);
    expect(find.text('Select any audio from Storage'), findsOneWidget);
  });

  testWidgets('own recordings can be picked', (tester) async {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    final lecture = File('${folder.path}/Lecture.wav')
      ..writeAsBytesSync([1, 2]);
    File? picked;
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => picked = await showModalBottomSheet<File>(
            context: context,
            builder: (_) => RecordingPicker(recordings: [lecture]),
          ),
          child: const Text('open'),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lecture'));
    await tester.pumpAndSettle();

    expect(picked?.path, lecture.path);
  });
}
