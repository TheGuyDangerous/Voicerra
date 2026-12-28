import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_engine.dart';
import '../helpers/installed_model.dart';

void main() {
  late FakeEngine engine;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    engine = FakeEngine()..total = const Duration(seconds: 10);
  });

  Future<void> pick(WidgetTester tester, File? file) async {
    await pumpScreen(
      tester,
      TranscribeScreen(
        pickAudio: () async => file,
        engine: engine,
        downloads: fakeModels(isReady: true),
      ),
    );
    await tester.tap(find.text('Pick an audio file'));
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows how far it is and then the text', (tester) async {
    await pick(tester, File('Lecture.wav'));
    engine.finishPiece('First.', second: 5);
    await tester.pump();
    expect(find.text('50%'), findsOneWidget);

    engine.finishPiece('Second.', second: 10);
    engine.end();
    await tester.pump();
    await tester.pump();

    expect(find.text('First. Second.'), findsOneWidget);
    expect(find.text('Pick an audio file'), findsOneWidget);
  });

  testWidgets('keeps the text when it is stopped', (tester) async {
    await pick(tester, File('Lecture.wav'));
    engine.finishPiece('First.', second: 5);
    await tester.pump();
    await tester.tap(find.text('Stop'));
    await tester.pump();
    await tester.pump();

    expect(find.text('First.'), findsOneWidget);
    expect(find.textContaining('Stopped'), findsOneWidget);
  });

  testWidgets('says that only WAV files can be read', (tester) async {
    await pick(tester, File('Song.mp3'));
    engine.fail('FormatException: not a WAV file');
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('Only WAV files can be read'), findsOneWidget);
  });

  testWidgets('cancelling the file picker changes nothing', (tester) async {
    await pick(tester, null);

    expect(find.text('Select any audio from Storage'), findsOneWidget);
    expect(engine.actions, isEmpty);
  });
}
