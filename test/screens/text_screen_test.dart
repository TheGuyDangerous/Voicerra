import 'package:flutter/services.dart';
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
      text: 'नमस्ते नानी।',
      start: Duration(seconds: 4),
      end: Duration(seconds: 6),
      language: 'hi-IN',
    ),
    SpeechPiece(
      text: 'मेरी गाड़ी नौ बजे आती है।',
      start: Duration(seconds: 11),
      end: Duration(seconds: 14),
      language: 'hi-IN',
    ),
  ];

  for (final look in Look.values) {
    testWidgets('${look.label} shows, copies and deletes a text', (
      tester,
    ) async {
      final copied = mockChannel('flutter/platform');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        copied.add(call);
        return null;
      });
      mockChannel('PonnamKarthik/fluttertoast', (_) => true);
      final texts = FakeTexts()
        ..put(
          SavedText.fromPieces(
            pieces,
            id: DateTime(2026, 12, 24, 14, 20).microsecondsSinceEpoch,
            title: 'Letter.m4a',
            length: const Duration(seconds: 90),
          ),
          pieces,
        );
      await pumpScreen(tester, HomeDriver(texts: texts).screen, look: look);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Letter.m4a'));
      await tester.tap(find.text('Letter.m4a'));
      await tester.pumpAndSettle();

      expect(find.text('Hindi'), findsOneWidget);
      expect(find.text('0:11'), findsOneWidget);
      expect(find.textContaining('1 minute'), findsOneWidget);

      final copy = look == Look.calm
          ? find.text('Copy')
          : find.byTooltip('Copy text');
      await tester.tap(copy);
      final clipboard = copied.singleWhere(
        (call) => call.method == 'Clipboard.setData',
      );
      expect('${clipboard.arguments}', contains('नानी। मेरी'));

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(texts.saved, isEmpty);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(texts.saved.values.single.$2, pieces);
      expect(find.text('Letter.m4a'), findsOneWidget);
    });
  }
}
