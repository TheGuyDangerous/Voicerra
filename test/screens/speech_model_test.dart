import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/theme/look.dart';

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
    addTearDown(
      () => SpeechSettings.instance.chooseModel(SpeechChoice.nemotron),
    );
  });

  for (final look in Look.values) {
    testWidgets('${look.label} changes to Tiny ASR in Hinglish', (
      tester,
    ) async {
      const screen = SettingsScreen();
      await pumpScreen(tester, screen, look: look, size: const Size(360, 1500));
      await pumpFiles(tester);
      expect(find.textContaining('Hinglish'), findsNothing);

      await tester.tap(find.text('Speech model'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Tiny ASR'));
      await tester.pumpAndSettle();
      expect(find.text('Indian languages'), findsOneWidget);
      await tester.tap(find.text('Hinglish'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);

      expect(find.text('Tiny ASR'), findsOneWidget);
      expect(find.text('Hinglish'), findsOneWidget);
      expect(find.textContaining('Speech to text: Hinglish'), findsOneWidget);
      expect(SpeechSettings.instance.modelFor().id, 'tiny-asr-hi-mr-ur');
      expect(tester.takeException(), isNull);
    });
  }
}
