import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';

void main() {
  const pieces = [
    SpeechPiece(
      text: 'Hoy hablamos de los viajes.',
      start: Duration.zero,
      end: Duration(seconds: 2),
      language: 'es-US',
    ),
    SpeechPiece(
      text: 'And now in English.',
      start: Duration(seconds: 2),
      end: Duration(seconds: 4),
      language: 'en-US',
    ),
  ];

  for (final look in Look.values) {
    testWidgets('${look.label} shows every language of a talk', (tester) async {
      final texts = FakeTexts();
      final text = SavedText.fromPieces(
        pieces,
        id: DateTime(2026).microsecondsSinceEpoch,
        title: '',
        length: const Duration(seconds: 4),
      );
      texts.put(text, pieces);
      final home = HomeDriver(texts: texts);
      await home.library.load();
      await pumpScreen(tester, home.screen, look: look);
      await tester.pumpAndSettle();
      expect(find.textContaining('Spanish, English'), findsOneWidget);

      final row = find.textContaining('Hoy hablamos').first;
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.text('Transcript'), findsOneWidget);
      expect(find.textContaining('Spanish, English'), findsOneWidget);
    });
  }
}
