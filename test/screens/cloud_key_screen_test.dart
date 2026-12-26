import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';

import '../helpers/app_driver.dart';
import '../helpers/cloud_key_json.dart';

void main() {
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));

  Future<void> save(WidgetTester tester, String text) async {
    await pumpScreen(tester, const CloudKeyScreen());
    await tester.enterText(find.byType(TextField), text);
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();
  }

  String fieldText(WidgetTester tester) {
    return tester.widget<TextField>(find.byType(TextField)).controller!.text;
  }

  testWidgets('explains a wrong key and stores nothing', (tester) async {
    await save(tester, '{"type": "authorized_user"}');

    expect(find.textContaining('not a service-account key'), findsOneWidget);
    expect(find.text('No key configured'), findsOneWidget);
    expect(await const CloudKeyService().load(), isNull);
  });

  testWidgets('saves a key and clears it from the field', (tester) async {
    await save(tester, cloudKeyJson());

    expect(find.text('Key configured'), findsOneWidget);
    expect(find.textContaining('transcriber@voicerra-test'), findsOneWidget);
    expect(fieldText(tester), isEmpty);
    expect(await const CloudKeyService().load(), isNotNull);
  });

  testWidgets('imports a key file without showing it', (tester) async {
    await pumpScreen(
      tester,
      CloudKeyScreen(pickKeyFile: () async => utf8.encode(cloudKeyJson())),
    );
    await tester.tap(find.text('Import'));
    await tester.pumpAndSettle();

    expect(find.text('Key configured'), findsOneWidget);
    expect(fieldText(tester), isEmpty);
  });

  testWidgets('removes a saved key', (tester) async {
    await const CloudKeyService().save(cloudKeyJson());
    await pumpScreen(tester, const CloudKeyScreen());
    await tester.tap(find.byTooltip('Remove key'));
    await tester.pumpAndSettle();

    expect(find.text('No key configured'), findsOneWidget);
    expect(await const CloudKeyService().load(), isNull);
  });
}
