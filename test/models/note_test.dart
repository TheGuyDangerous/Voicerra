import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';

void main() {
  final note = Note(
    id: 7,
    number: 3,
    title: 'Groceries',
    description: 'Milk, eggs',
    createdTime: DateTime.utc(2022, 11, 12, 7, 37, 59),
    source: NoteSource.spoken,
  );

  test('toJson uses the column names of the database', () {
    expect(note.toJson(), {
      '_id': 7,
      'isImportant': 0,
      'number': 3,
      'title': 'Groceries',
      'description': 'Milk, eggs',
      'time': '2022-11-12T07:37:59.000Z',
      'source': 'spoken',
    });
  });

  test('fromJson reads back what toJson wrote', () {
    expect(Note.fromJson(note.toJson()).toJson(), note.toJson());
    expect(Note.fromJson({...note.toJson(), 'source': ''}).source, isNull);
  });

  test('a note without a title shows its first words', () {
    final untitled = note.copy(
      title: '',
      description: 'Call the bank about the new card today\nBefore Friday',
    );

    expect(untitled.heading, 'Call the bank about the new');
    expect(untitled.rest, 'card today\nBefore Friday');
  });
}
