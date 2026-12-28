import 'dart:convert';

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

Future<void> hear(WidgetTester tester, String words) async {
  await _send(tester, 'notifyStatus', 'listening');
  for (int step = 0; step < 60; step++) {
    await _send(tester, 'soundLevelChange', (step * 37 % 11) * (step % 7) / 6);
  }
  final result = {
    'alternates': [
      {'recognizedWords': words, 'confidence': 0.9},
    ],
    'resultType': 0,
    'finalResult': false,
  };
  await _send(tester, 'textRecognition', jsonEncode(result));
  await tester.pump();
}

Future<void> _send(WidgetTester tester, String method, Object message) {
  return tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    'plugin.csdcorp.com/speech_to_text',
    const StandardMethodCodec().encodeMethodCall(MethodCall(method, message)),
    null,
  );
}
