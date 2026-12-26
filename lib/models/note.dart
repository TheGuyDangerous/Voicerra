class Note {
  final int? id;
  final bool isImportant;
  final int number;
  final String title;
  final String description;
  final DateTime createdTime;

  const Note({
    this.id,
    this.isImportant = true,
    this.number = 0,
    required this.title,
    required this.description,
    required this.createdTime,
  });

  factory Note.fromJson(Map<String, Object?> json) {
    return Note(
      id: json['_id'] as int?,
      isImportant: json['isImportant'] == 1,
      number: json['number'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      createdTime: DateTime.parse(json['time'] as String),
    );
  }

  Note copy({int? id, String? title, String? description}) {
    return Note(
      id: id ?? this.id,
      isImportant: isImportant,
      number: number,
      title: title ?? this.title,
      description: description ?? this.description,
      createdTime: createdTime,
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
    };
  }
}
