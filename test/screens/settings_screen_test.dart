import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:voicerra/screens/cloud_key/cloud_key_screen.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/cloud_key_service.dart';

import '../helpers/app_driver.dart';
import '../helpers/cloud_key_json.dart';

void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Voicerra',
      packageName: 'com.voicerra',
      version: '5.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
  });

  testWidgets('shows the version and offers to add a key', (tester) async {
    await pumpScreen(tester, const SettingsScreen());

    expect(find.text('Version 5.0.0'), findsOneWidget);
    expect(find.text('Add a Google Cloud key to turn it on'), findsOneWidget);
  });

  testWidgets('a configured key opens its page', (tester) async {
    await const CloudKeyService().save(cloudKeyJson());
    await pumpScreen(tester, const SettingsScreen());

    await tester.tap(find.text('Google Cloud key configured'));
    await tester.pumpAndSettle();

    expect(find.byType(CloudKeyScreen), findsOneWidget);
    expect(find.text('Key configured'), findsOneWidget);
  });
}
