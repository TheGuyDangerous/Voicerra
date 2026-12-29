import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_player.dart';
import '../helpers/fake_voice.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} trims a made audio', (tester) async {
      mockSupportFolder();
      FakePlayer(canPlay: true);
      MadeAudio? audio;
      await tester.runAsync(() async {
        final order = VoiceOrder(
          title: 'Letter',
          text:
              'My train reaches Lucknow at nine in the evening. '
              'Please do not wait for me with the dinner tonight.',
          language: 'en',
          voice: readyVoices.first,
        );
        audio = await AudioMaker(FakeVoice()).make(order, VoiceKind.ready);
      });
      await pumpScreen(tester, AudioScreen(audio: audio!), look: look);
      await pumpFiles(tester);

      await tester.scrollUntilVisible(find.text('Trim'), 100);
      await tester.tap(find.text('Trim'));
      await tester.pumpAndSettle();
      final slider = tester.widget<RangeSlider>(find.byType(RangeSlider));
      slider.onChanged!(const RangeValues(0.5, 1));
      await tester.pump();
      await tester.tap(find.text('Keep this part'));
      await tester.pumpAndSettle();
      final cutWords = find.textContaining('My train');
      await pumpFiles(tester, until: () => cutWords.evaluate().isEmpty);
      await pumpFiles(tester);

      expect(cutWords, findsNothing);
      expect(find.textContaining('Please do not'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
