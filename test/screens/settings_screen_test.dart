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
    await pumpScreen(
      tester,
      const SettingsScreen(),
      size: const Size(393, 1250),
    );
    await pumpFiles(tester);

    expect(find.text('Version 5.0.0'), findsOneWidget);
    expect(find.text('Not on this device, 652.3 MB'), findsOneWidget);
    expect(find.text('Not on this device, 138.6 MB'), findsOneWidget);
    expect(find.text('Not on this device, 578.5 MB'), findsOneWidget);
    expect(find.text('Download'), findsNWidgets(5));
  });

  testWidgets('keeps the chosen language', (tester) async {
    await pumpScreen(
      tester,
      const SettingsScreen(),
      size: const Size(393, 1100),
    );
    await pumpFiles(tester);

    await tester.tap(find.text('28 languages'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hin');
    await tester.pump();
    expect(find.text('French'), findsNothing);
    await tester.tap(find.text('Hindi'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(find.text('Hindi'), findsOneWidget);
    await SpeechSettings.instance.load();
    expect(SpeechSettings.instance.value.code, 'hi-IN');
  });
}
