import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/services/app_licences.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/split_driver.dart';

void main() {
  testWidgets('the keyboard leaves the last language in view', (tester) async {
    await pumpApp(tester, size: sideways);
    await openTab(tester, 'Settings');
    await tester.ensureVisible(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('You speak'));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 420);
    await tester.pumpAndSettle();

    await tester.drag(find.text('Hinglish'), const Offset(0, -9000));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.text(tinyLanguages.last.name)).bottom,
      lessThan(414),
    );
  });

  testWidgets('licences open in the style of the app', (tester) async {
    LicenseRegistry.reset();
    LicenseRegistry.addLicense(appLicences);
    await pumpApp(tester, size: sideways);
    await openTab(tester, 'Settings');
    await tester.drag(find.text('Models'), const Offset(0, -900));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Licences'));
    await pumpFiles(tester);
    expect(find.text('Licences'), findsNWidgets(2));

    await tester.tap(find.text('Voice model: Pocket TTS'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Kyutai'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Voice model: Pocket TTS'), findsOneWidget);
  });

  testWidgets('an open note moves beside the list in a wider window', (
    tester,
  ) async {
    await pumpApp(tester);
    await openTab(tester, 'Notes');
    await tester.tap(find.byTooltip('New note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Call the bank');
    final state = tester.state(find.byType(NoteScreen));

    for (final size in [sideways, upright, phone, sideways]) {
      await resize(tester, size);
      expect(tester.takeException(), isNull);
      expect(tester.state(find.byType(NoteScreen)), state);
      final page = tester.element(find.byType(NoteScreen));
      expect(ModalRoute.of(page), isA<EntryRoute<void>>());
      expect(find.text('Call the bank'), findsWidgets);
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
