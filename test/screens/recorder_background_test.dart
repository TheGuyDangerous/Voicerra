import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('a recording pauses in the background', (tester) async {
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 1});
    mockChannel('plugins.flutter.io/path_provider', (_) => '/cache');
    final calls = mockChannel('com.llfbandit.record/messages', (call) {
      if (call.method != 'create') return null;
      final id = (call.arguments as Map<Object?, Object?>)['recorderId'];
      tester.binding.defaultBinaryMessenger.setMockStreamHandler(
        EventChannel('com.llfbandit.record/events/$id'),
        MockStreamHandler.inline(
          onListen: (_, sink) {
            sink.success(1);
          },
        ),
      );
      return null;
    });
    await pumpScreen(tester, const RecorderScreen());
    await tester.tap(find.byTooltip('Record'));
    await tester.pump();
    await tester.pump();
    expect(find.byTooltip('Pause'), findsOneWidget);

    sendToBackground(tester);
    await tester.pump();

    expect(calls.map((call) => call.method), contains('pause'));
  });
}
