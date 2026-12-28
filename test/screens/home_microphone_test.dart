import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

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
}
