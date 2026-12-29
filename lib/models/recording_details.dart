import 'package:voicerra/models/recording_step.dart';

class RecordingDetails {
  final String name;
  final Duration length;
  final List<Duration> marks;
  final int? textId;
  final RecordingStep step;
  final int tries;
  final String language;

  const RecordingDetails({
    required this.name,
    this.length = Duration.zero,
    this.marks = const [],
    this.textId,
    this.step = RecordingStep.open,
    this.tries = 0,
    this.language = '',
  });

  factory RecordingDetails.fromRow(Map<String, Object?> row) {
    final marks = row['marks'] as String;
    return RecordingDetails(
      name: row['name'] as String,
      length: Duration(milliseconds: row['length'] as int),
      marks: [
        for (final mark in marks.split(' '))
          if (mark.isNotEmpty) Duration(milliseconds: int.parse(mark)),
      ],
      textId: row['text'] as int?,
      step: RecordingStep.values.byName(row['step'] as String),
      tries: row['tries'] as int,
      language: row['language'] as String,
    );
  }

  RecordingDetails copy({
    String? name,
    Duration? length,
    List<Duration>? marks,
    int? textId,
    RecordingStep? step,
    int? tries,
    String? language,
  }) {
    return RecordingDetails(
      name: name ?? this.name,
      length: length ?? this.length,
      marks: marks ?? this.marks,
      textId: textId ?? this.textId,
      step: step ?? this.step,
      tries: tries ?? this.tries,
      language: language ?? this.language,
    );
  }

  RecordingDetails waiting(String? language) =>
      copy(step: RecordingStep.waiting, tries: 0, language: language);

  RecordingDetails tried(int textId) => copy(textId: textId, tries: tries + 1);

  Map<String, Object?> toRow() {
    return {
      'name': name,
      'length': length.inMilliseconds,
      'marks': marks.map((mark) => mark.inMilliseconds).join(' '),
      'text': textId,
      'step': step.name,
      'tries': tries,
      'language': language,
    };
  }
}
