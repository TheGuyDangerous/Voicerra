import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/widgets/notes/note_card.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('shows the title and the date, and opens on a tap', (
    tester,
  ) async {
    int taps = 0;
    final note = Note(
      title: 'Standup',
      description: 'Discuss CI',
      createdTime: DateTime(2022, 11, 12),
    );
    await pumpScreen(
      tester,
      Center(
        child: NoteCard(note: note, index: 1, onTap: () => taps++),
      ),
    );

    expect(find.text('Nov 12, 2022'), findsOneWidget);
    expect(find.text('Discuss CI'), findsNothing);
    await tester.tap(find.text('Standup'));
    expect(taps, 1);
  });
}
