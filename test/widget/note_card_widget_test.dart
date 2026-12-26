import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/model/note.dart';
import 'package:voicerra/widget/note_card_widget.dart';

void main() {
  final note = Note(
    id: 1,
    isImportant: false,
    number: 0,
    title: 'Standup',
    description: 'Discuss CI',
    createdTime: DateTime(2022, 11, 12),
  );

  Future<void> pumpCard(WidgetTester tester, int index) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: NoteCardWidget(note: note, index: index),
        ),
      ),
    ),
  );

  testWidgets('shows the title and the formatted creation date', (
    tester,
  ) async {
    await pumpCard(tester, 0);

    expect(find.text('Standup'), findsOneWidget);
    expect(find.text('Nov 12, 2022'), findsOneWidget);
    expect(find.text('Discuss CI'), findsNothing);
  });

  testWidgets('alternates card heights by position', (tester) async {
    const card = NoteCardWidget;
    final heights = <double>[];
    for (var index = 0; index < 4; index++) {
      await pumpCard(tester, index);
      heights.add(tester.getSize(find.byType(card)).height);
    }

    expect(heights[0], lessThan(heights[1]));
    expect(heights[1], heights[2]);
    expect(heights[3], heights[0]);
  });

  test('getMinHeight cycles every four cards', () {
    final widget = NoteCardWidget(note: note, index: 0);

    expect(
      [for (var i = 0; i < 8; i++) widget.getMinHeight(i)],
      [100, 150, 150, 100, 100, 150, 150, 100],
    );
  });
}
