import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';
import '../helpers/real_texts.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} asks for a format before it shares', (
      tester,
    ) async {
      mockSupportFolder();
      final shared = mockChannel('dev.fluttercommunity.plus/share');
      final texts = FakeTexts();
      const text = SavedText(id: 5, title: 'Talk', opening: 'Hello.');
      texts.put(text, piecesOf(['Hello.', 'How are you?']));
      final home = HomeDriver(texts: texts);
      await home.library.load();
      final page = TextScreen(text: text, live: home.translation);
      await pumpScreen(tester, page, look: look);
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Share text'));
      await tester.pumpAndSettle();
      expect(shared, isEmpty);
      expect(find.text('VTT subtitles'), findsOneWidget);

      await tester.tap(find.text('SRT subtitles'));
      await pumpFiles(tester, until: () => shared.isNotEmpty);
      expect('${shared.single.arguments}', contains('Talk.srt'));
    });
  }
}
