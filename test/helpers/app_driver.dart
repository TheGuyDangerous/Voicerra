import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/theme/app_theme.dart';
import 'package:voicerra/theme/color_theme.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/theme/look_scope.dart';

Future<LookController> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  Size size = const Size(393, 852),
  Look look = Look.calm,
  bool keepsData = false,
}) async {
  if (!keepsData) SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final controller = LookController();
  await controller.setLook(look);
  await tester.pumpWidget(
    LookScope(
      controller: controller,
      child: MaterialApp(
        theme: appTheme(look, ColorTheme.green, Brightness.dark),
        home: screen,
      ),
    ),
  );
  await tester.pump();
  return controller;
}

Future<void> pumpFiles(WidgetTester tester, {bool Function()? until}) async {
  for (int turn = 0; turn < (until == null ? 40 : 1000); turn++) {
    if (until?.call() ?? false) return;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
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
