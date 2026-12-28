import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/main.dart';
import 'package:voicerra/theme/look_controller.dart';

import 'app_driver.dart';

Future<LookController> pumpApp(
  WidgetTester tester, {
  Object Function()? readNotes,
}) async {
  FlutterSecureStorage.setMockInitialValues({});
  SharedPreferences.setMockInitialValues({});
  PackageInfo.setMockInitialValues(
    appName: 'Voicerra',
    packageName: 'com.voicerra',
    version: '5.0.0',
    buildNumber: '1',
    buildSignature: '',
  );
  databaseFactory = databaseFactorySqflitePlugin;
  mockChannel('com.tekartik.sqflite', (call) {
    return switch (call.method) {
      'getDatabasesPath' => '/databases',
      'openDatabase' => 1,
      'query' => readNotes?.call() ?? <String, Object?>{},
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
