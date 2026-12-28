import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/speech_model.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';
import '../helpers/installed_model.dart';

void main() {
  testWidgets('releases the microphone when another tab opens', (tester) async {
    final home = HomeDriver();
    Widget tabs(int index) =>
        IndexedStack(index: index, children: [home.screen, const Scaffold()]);
    await pumpScreen(tester, tabs(0));
    await home.tapMic(tester);
    expect(home.microphone.isOpen, isTrue);

    await pumpScreen(tester, tabs(1));

    expect(home.microphone.isOpen, isFalse);
  });

  testWidgets('releases the microphone in the background', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    sendToBackground(tester);

    expect(home.microphone.isOpen, isFalse);
  });

  testWidgets('stays off when the model arrives in the background', (
    tester,
  ) async {
    final home = HomeDriver(hasModel: false);
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);
    sendToBackground(tester);

    (home.downloads.store as FakeStore).isReady = true;
    home.downloads.end(speechModel);
    await tester.pumpAndSettle();
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.text('One download first'), findsNothing);
    expect(home.microphone.isOpen, isFalse);
  });
}
