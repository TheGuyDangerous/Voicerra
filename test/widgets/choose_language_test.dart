import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/models/download_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/installed_model.dart';

class HindiStore extends FakeStore {
  HindiStore() : super(isReady: false);

  @override
  Future<bool> isInstalled(PhoneModel model) async =>
      model.id == 'tiny-asr-hi-mr-ur';
}

void main() {
  final settings = SpeechSettings.instance;
  late ModelDownloads downloads;

  Future<void> open(WidgetTester tester, Look look) async {
    mockApp();
    mockSupportFolder();
    downloads = ModelDownloads(store: HindiStore(), storage: FakeStorage());
    await settings.choose(hinglishLanguage);
    await pumpScreen(
      tester,
      SettingsScreen(downloads: downloads),
      look: look,
      keepsData: true,
    );
    await pumpFiles(tester);
  }

  Future<void> choose(WidgetTester tester, String language) async {
    await tester.ensureVisible(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), language);
    await tester.pump();
    await tester.tap(find.widgetWithText(InkWell, language).last);
    await tester.pumpAndSettle();
  }

  for (final look in Look.values) {
    testWidgets('${look.label} asks for nothing when a language is ready', (
      tester,
    ) async {
      await open(tester, look);
      await choose(tester, 'Marathi');

      expect(find.textContaining('Download 3'), findsNothing);
      expect(settings.value.name, 'Marathi');
    });

    testWidgets('${look.label} keeps the language without a download', (
      tester,
    ) async {
      await open(tester, look);
      await choose(tester, 'Punjabi');
      expect(find.text('Get Punjabi'), findsOneWidget);
      await tester.tap(find.text('Not now'));
      await tester.pumpAndSettle();
      expect(settings.value, hinglishLanguage);

      downloads.show(settings.modelFor('pa'), const DownloadState());
      await choose(tester, 'Punjabi');
      await tester.tapAt(const Offset(200, 10));
      await tester.pumpAndSettle();
      expect(settings.value.name, 'Punjabi');
    });
  }
}
