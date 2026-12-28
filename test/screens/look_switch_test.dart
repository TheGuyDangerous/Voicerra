import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_speech.dart';

void main() {
  testWidgets('a recording goes on when the look changes', (tester) async {
    final recorder = FakeRecorder();
    final look = await pumpApp(tester);
    await pumpFiles(tester);
    await openTab(tester, 'Recorder');
    await tester.tap(find.byTooltip('Record'));
    await pumpFiles(tester);
    expect(find.byTooltip('Pause'), findsOneWidget);

    await look.setLook(Look.studio);
    await pumpFiles(tester);

    expect(find.byTooltip('Pause'), findsOneWidget);
    expect(recorder.calls, isNot(contains('stop')));
    expect(recorder.calls, isNot(contains('dispose')));
  });

  testWidgets('listening and the open page stay when the look changes', (
    tester,
  ) async {
    final calls = mockSpeech(isAllowed: true);
    final look = await pumpApp(tester);
    await startListening(tester);

    await look.setLook(Look.studio);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byTooltip('Stop listening'), findsOneWidget);
    expect(calls.map((call) => call.method), isNot(contains('stop')));

    await tester.tap(find.text('Open file'));
    await tester.pumpAndSettle();
    await look.setLook(Look.calm);
    await tester.pumpAndSettle();

    expect(calls.map((call) => call.method), contains('stop'));
    expect(find.byType(TranscribeScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
