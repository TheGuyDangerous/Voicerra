import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/all_texts_screen.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';
import '../helpers/split_driver.dart';

void main() {
  Future<HomeDriver> openList(WidgetTester tester, Look look) async {
    mockSupportFolder();
    final texts = FakeTexts();
    for (int id = 1; id < 12; id++) {
      texts.put(SavedText(id: id, title: 'Talk $id', opening: 'Hello'));
    }
    final home = HomeDriver(
      texts: texts,
      pickAudio: () async => File('Interview.m4a'),
    );
    await pumpScreen(tester, home.screen, size: sideways, look: look);
    await tester.pumpAndSettle();
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    return home;
  }

  for (final look in Look.values) {
    testWidgets('${look.label} writes a chosen file beside the list', (
      tester,
    ) async {
      final home = await openList(tester, look);
      home.engine.total = const Duration(seconds: 10);
      await tester.tap(find.byTooltip('Open an audio file'));
      await pumpFiles(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.text('From this device'));
      await tester.pumpAndSettle();

      final page = tester.element(find.byType(TextScreen));
      expect(ModalRoute.of(page), isA<EntryRoute<void>>());
      expect(find.text('Your texts').hitTestable(), findsOneWidget);
      home.engine.end();
      await tester.pumpAndSettle();
    });

    testWidgets('${look.label} leaves the list with its own arrow', (
      tester,
    ) async {
      await openList(tester, look);
      await tester.tap(find.text('Talk 9'));
      await tester.pumpAndSettle();
      expect(find.byType(TextScreen), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(TextScreen), findsNothing);
      expect(find.byType(AllTextsScreen), findsNothing);
    });
  }
}
