import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/widgets/common/listening_wave.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('says that listening failed', (tester) async {
    const speech = 'plugin.csdcorp.com/speech_to_text';
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 1});
    mockChannel(speech, (_) => true);
    await pumpScreen(tester, const HomeScreen());
    await tester.tap(find.byTooltip('Start listening'));
    await tester.pump();
    await tester.pump();
    expect(find.byType(ListeningWave), findsOneWidget);

    const error = '{"errorMsg": "error_listen_failed", "permanent": true}';
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      speech,
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('notifyError', error),
      ),
      null,
    );
    await tester.pump();

    expect(find.textContaining('stopped listening'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
  });

  testWidgets('says when listening cannot start', (tester) async {
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 1});
    mockChannel('plugin.csdcorp.com/speech_to_text', (call) {
      if (call.method != 'listen') return true;
      throw PlatformException(code: 'noRecognizerError');
    });
    await pumpScreen(tester, const HomeScreen());

    await tester.tap(find.byTooltip('Start listening'));
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('no speech recognition'), findsOneWidget);
    expect(find.byType(ListeningWave), findsNothing);
  });
}
