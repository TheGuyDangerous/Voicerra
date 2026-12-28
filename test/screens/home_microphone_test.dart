import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/models/speech_model.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';
import '../helpers/installed_model.dart';

void main() {
  testWidgets('releases the microphone in the background', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    await home.tapMic(tester);

    sendToBackground(tester);
    expect(home.microphone.isOpen, isFalse);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.textContaining('when you left the app'), findsOneWidget);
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
