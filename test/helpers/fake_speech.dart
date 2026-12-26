import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_driver.dart';

void mockMicrophone({required bool isAllowed}) {
  mockChannel(
    'flutter.baseflow.com/permissions/methods',
    (_) => {7: isAllowed ? 1 : 0},
  );
}

List<MethodCall> mockSpeech({required bool isAllowed}) {
  mockMicrophone(isAllowed: true);
  return mockChannel(
    'plugin.csdcorp.com/speech_to_text',
    (call) => call.method == 'stop' ? null : isAllowed,
  );
}

Future<void> startListening(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Start listening'));
  await tester.pump();
  await tester.pump();
}
