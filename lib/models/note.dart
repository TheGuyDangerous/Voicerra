import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/utils/first_words.dart';

class Note {
  final int id;
  final bool isImportant;
  final int number;
  final String title;
  final String description;
  final DateTime createdTime;
  final NoteSource? source;

  const Note({
    required this.id,
    this.isImportant = false,
    this.number = 0,
    this.title = '',
    this.description = '',
    required this.createdTime,
    this.source,
  });

  factory Note.now({
    String title = '',
    String description = '',
    NoteSource source = NoteSource.typed,
  }) {
    final now = DateTime.now();
    return Note(
      id: now.microsecondsSinceEpoch,
      title: title,
      description: description,
      createdTime: now,
      source: source,
    );
  }

  factory Note.fromJson(Map<String, Object?> json) {
    return Note(
      id: json['_id'] as int,
      isImportant: json['isImportant'] == 1,
      number: json['number'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      createdTime: DateTime.parse(json['time'] as String),
      source: NoteSource.values.asNameMap()[json['source']],
    );
  }

  bool get isEmpty => title.isEmpty && description.isEmpty;

  String get heading => title.isEmpty ? _firstWords : title;

  String get rest =>
      (title.isEmpty ? description.substring(_firstWords.length) : description)
          .trim();

  String get _firstWords => firstWords(description.split('\n').first);

  bool contains(String words) =>
      '$title\n$description'.toLowerCase().contains(words.toLowerCase());

  Note copy({
    String? title,
    String? description,
    bool? isImportant,
    NoteSource? source,
  }) {
    return Note(
      id: id,
      isImportant: isImportant ?? this.isImportant,
      number: number,
      title: title ?? this.title,
      description: description ?? this.description,
      createdTime: createdTime,
      source: source ?? this.source,
    );
  }

  Map<String, Object?> toJson() {
    return {
      '_id': id,
      'isImportant': isImportant ? 1 : 0,
      'number': number,
      'title': title,
      'description': description,
      'time': createdTime.toIso8601String(),
      'source': source?.name ?? '',
    };
  }
}
