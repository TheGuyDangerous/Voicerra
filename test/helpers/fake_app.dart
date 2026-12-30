import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/main.dart';
import 'package:voicerra/theme/look_controller.dart';

import 'app_driver.dart';
import 'fake_downloads.dart';

void mockApp() {
  SharedPreferences.setMockInitialValues({});
  PackageInfo.setMockInitialValues(
    appName: 'Voicerra',
    packageName: 'com.voicerra',
    version: '5.0.0',
    buildNumber: '1',
    buildSignature: '',
  );
}

Future<LookController> pumpApp(
  WidgetTester tester, {
  Object Function()? readNotes,
  bool hasFolder = false,
  Size size = const Size(412, 915),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  mockApp();
  if (!hasFolder) mockSupportFolder();
  databaseFactory = databaseFactorySqflitePlugin;
  mockChannel('com.tekartik.sqflite', (call) {
    return switch (call.method) {
      'getDatabasesPath' => '/databases',
      'openDatabase' => 1,
      'query' when '${call.arguments}'.contains('notes') =>
        readNotes?.call() ?? <String, Object?>{},
      'query' => <String, Object?>{},
      _ => null,
    };
  });
  final look = LookController();
  await look.setMode(ThemeMode.dark);
  await tester.pumpWidget(MyApp(look: look));
  await tester.pumpAndSettle();
  return look;
}

Future<void> openTab(WidgetTester tester, String name) async {
  await tester.tap(find.bySemanticsLabel(name));
  await tester.pumpAndSettle();
}
