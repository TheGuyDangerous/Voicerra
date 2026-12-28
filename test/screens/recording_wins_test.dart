import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('Home does not listen while a recording runs', (tester) async {
    final home = HomeDriver();
    await pumpScreen(tester, home.screen);
    MicrophoneTurn.instance.isRecording = true;
    addTearDown(() => MicrophoneTurn.instance.isRecording = false);

    await home.tapMic(tester);

    expect(find.text(MicrophoneTaken.message), findsOneWidget);
    expect(home.microphone.isOpen, isFalse);
    expect(home.engine.actions, isEmpty);
  });
}
