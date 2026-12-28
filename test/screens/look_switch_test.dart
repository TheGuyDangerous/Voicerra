import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('a recording goes on when the look changes', (tester) async {
    final recorder = FakeRecorder();
    final look = await pumpApp(tester, hasFolder: true);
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

  testWidgets('listening goes on when the look changes', (tester) async {
    final home = HomeDriver();
    final look = await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    await look.setLook(Look.studio);
    await tester.pumpAndSettle();

    expect(find.byTooltip('Stop listening'), findsOneWidget);
    expect(home.microphone.isOpen, isTrue);
  });

  testWidgets('an open page stays when the look changes', (tester) async {
    final look = await pumpApp(tester);
    await openTab(tester, 'Notes');
    await tester.tap(find.byTooltip('New note'));
    await tester.pumpAndSettle();

    await look.setLook(Look.studio);
    await tester.pumpAndSettle();

    expect(find.byType(NoteScreen), findsOneWidget);
  });
}
