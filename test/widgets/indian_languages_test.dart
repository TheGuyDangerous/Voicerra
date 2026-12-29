import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/languages/reading_language.dart';

import '../helpers/app_driver.dart';

void main() {
  SpokenLanguage? picked;

  Future<void> open(WidgetTester tester, Look look) async {
    await pumpScreen(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => picked = await pickReadingLanguage(
            context,
            subtitle: 'Offline.',
            selected: null,
            first: [translationLanguageOf('hi')!],
          ),
          child: const Text('open'),
        ),
      ),
      look: look,
      size: const Size(393, 9000),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  for (final look in Look.values) {
    testWidgets('${look.label} shows Indian languages first', (tester) async {
      await open(tester, look);
      double top(String text) => tester.getTopLeft(find.text(text)).dy;
      expect(top('Hindi'), lessThan(top('Indian languages')));
      expect(top('Indian languages'), lessThan(top('Marathi')));
      expect(top('Telugu'), lessThan(top('Other languages')));
      expect(top('Other languages'), lessThan(top('Albanian')));
      expect(tester.takeException(), isNull);

      await tester.enterText(find.byType(EditableText), 'tamil');
      await tester.pumpAndSettle();
      expect(find.text('Other languages'), findsNothing);
      await tester.tap(find.text('Tamil'));
      await tester.pumpAndSettle();
      expect(picked?.code, 'ta');
    });
  }

  test('there are fifteen Indian languages', () {
    expect(indianLanguages, hasLength(15));
    expect(translationLanguages, hasLength(102));
  });
}
