import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_theme.dart';
import 'package:voicerra/theme/color_scheme.dart';

Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  Size size = const Size(393, 852),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(theme: appTheme(darkColorScheme), home: screen),
  );
  await tester.pump();
}

Future<void> pumpFiles(WidgetTester tester) async {
  for (int turn = 0; turn < 40; turn++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 2)),
    );
    await tester.pump();
  }
}

List<MethodCall> mockChannel(
  String name, [
  Object? Function(MethodCall call)? answer,
]) {
  final calls = <MethodCall>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final channel = MethodChannel(name);
  messenger.setMockMethodCallHandler(channel, (call) async {
    calls.add(call);
    return answer?.call(call);
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return calls;
}

void sendToBackground(WidgetTester tester) {
  tester.binding
    ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
    ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
  addTearDown(
    () => tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed),
  );
}
