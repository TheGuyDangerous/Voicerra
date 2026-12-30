import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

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
    await tester.pumpAndSettle();
    sendToBackground(tester);

    (home.downloads.store as FakeStore).isReady = true;
    home.downloads.end(SpeechSettings.instance.modelFor());
    await tester.pumpAndSettle();
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.text('You speak'), findsOneWidget);
    expect(home.microphone.isOpen, isFalse);
  });
}
