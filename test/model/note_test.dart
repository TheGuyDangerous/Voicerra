import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/model/note.dart';

void main() {
  final created = DateTime.utc(2022, 11, 12, 7, 37, 59);
  final note = Note(
    id: 7,
    isImportant: true,
    number: 3,
    title: 'Groceries',
    description: 'Milk, eggs',
    createdTime: created,
  );

  group('Note', () {
    test('toJson uses the database column names and SQLite types', () {
      expect(note.toJson(), {
        '_id': 7,
        'title': 'Groceries',
        'isImportant': 1,
        'number': 3,
        'description': 'Milk, eggs',
        'time': '2022-11-12T07:37:59.000Z',
      });
      expect(note.copy(isImportant: false).toJson()['isImportant'], 0);
    });

    test('fromJson reverses toJson', () {
      final restored = Note.fromJson(note.toJson());

      expect(restored.id, note.id);
      expect(restored.isImportant, isTrue);
      expect(restored.number, note.number);
      expect(restored.title, note.title);
      expect(restored.description, note.description);
      expect(restored.createdTime, created);
    });

    test('fromJson treats any value other than 1 as not important', () {
      final row = {...note.toJson(), 'isImportant': 0};

      expect(Note.fromJson(row).isImportant, isFalse);
    });

    test('a new note has no id until the database assigns one', () {
      final draft = Note(
        isImportant: false,
        number: 0,
        title: 't',
        description: 'd',
        createdTime: created,
      );

      expect(draft.id, isNull);
      expect(draft.toJson()['_id'], isNull);
      expect(draft.copy(id: 42).id, 42);
    });

    test('copy replaces only the given fields', () {
      final edited = note.copy(title: 'Shopping', number: 4);

      expect(edited.title, 'Shopping');
      expect(edited.number, 4);
      expect(edited.id, note.id);
      expect(edited.description, note.description);
      expect(edited.createdTime, note.createdTime);
      expect(edited.isImportant, note.isImportant);
    });
  });

  test('NoteFields.values lists every column once', () {
    expect(NoteFields.values, [
      '_id',
      'isImportant',
      'number',
      'title',
      'description',
      'time',
    ]);
    expect(tableNotes, 'notes');
  });
}
