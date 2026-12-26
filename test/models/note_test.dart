import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/note.dart';

void main() {
  final note = Note(
    id: 7,
    number: 3,
    title: 'Groceries',
    description: 'Milk, eggs',
    createdTime: DateTime.utc(2022, 11, 12, 7, 37, 59),
  );

  test('toJson uses the column names of the database', () {
    expect(note.toJson(), {
      '_id': 7,
      'isImportant': 1,
      'number': 3,
      'title': 'Groceries',
      'description': 'Milk, eggs',
      'time': '2022-11-12T07:37:59.000Z',
    });
  });

  test('fromJson reads back what toJson wrote', () {
    expect(Note.fromJson(note.toJson()).toJson(), note.toJson());
    expect(
      Note.fromJson({...note.toJson(), 'isImportant': 0}).isImportant,
      isFalse,
    );
  });

  test('copy replaces only the given fields', () {
    final edited = note.copy(title: 'Shopping');

    expect(edited.toJson(), {...note.toJson(), 'title': 'Shopping'});
  });
}
