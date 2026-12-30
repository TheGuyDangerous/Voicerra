import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/installed_model.dart';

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
    await pumpScreen(
      tester,
      const SettingsScreen(),
      size: const Size(393, 1250),
    );
    await pumpFiles(tester);

    expect(find.text('Version 5.0.0'), findsOneWidget);
    expect(find.textContaining('Not on this device'), findsWidgets);
    expect(find.text('Not on this device, 138.6 MB'), findsOneWidget);
    expect(find.text('Not on this device, 578.5 MB'), findsOneWidget);
    expect(find.text('Download'), findsWidgets);
  });

  testWidgets('keeps the chosen language', (tester) async {
    await pumpScreen(
      tester,
      SettingsScreen(downloads: fakeModels(isReady: true)),
      size: const Size(393, 1100),
    );
    await pumpFiles(tester);

    await tester.ensureVisible(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hin');
    await tester.pump();
    expect(find.text('French'), findsNothing);
    await tester.tap(find.text('Hindi').last);
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(find.text('Hindi'), findsOneWidget);
    await SpeechSettings.instance.load();
    expect(SpeechSettings.instance.value.code, 'hi-IN');
  });
}
