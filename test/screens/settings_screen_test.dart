import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';

void main() {
  setUp(() {
    mockSupportFolder();
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Voicerra',
      packageName: 'com.voicerra',
      version: '5.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
  });

  testWidgets('shows the version and the state of the model', (tester) async {
    await pumpScreen(tester, const SettingsScreen());
    await pumpFiles(tester);

    expect(find.text('5.0.0'), findsOneWidget);
    expect(find.text('Not on this phone yet'), findsOneWidget);
  });

  testWidgets('keeps the chosen language', (tester) async {
    await pumpScreen(tester, const SettingsScreen());
    await pumpFiles(tester);

    await tester.tap(find.text('Find it automatically'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Hindi'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Hindi'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(find.text('Hindi'), findsOneWidget);
    expect(await const SpeechSettings().loadLanguage(), 'hi-IN');
  });
}
