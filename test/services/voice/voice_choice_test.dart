import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/services/voice/voice_choice.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  testWidgets('a voice chosen on one page reaches the other', (tester) async {
    mockSupportFolder();
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(() async {
      final tab = VoiceChoice();
      final page = VoiceChoice();
      await tab.load();

      await page.choose(readyVoices.last);
      await tab.load();
      expect(tab.value.id, readyVoices.last.id);
    });
  });

  testWidgets('loading does not undo a new choice', (tester) async {
    mockSupportFolder();
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(() async {
      final choice = VoiceChoice();
      final loading = choice.load();
      final choosing = choice.choose(readyVoices.last);
      await Future.wait([loading, choosing]);
      expect(choice.value.id, readyVoices.last.id);
    });
  });
}
