import 'package:voicerra/models/read_piece.dart';

class MadeAudio {
  final String path;
  final String title;
  final String text;
  final String voiceId;
  final String voiceName;
  final DateTime madeAt;
  final List<ReadPiece> pieces;

  const MadeAudio({
    required this.path,
    required this.title,
    required this.text,
    required this.voiceId,
    required this.voiceName,
    required this.madeAt,
    required this.pieces,
  });

  Duration get length => pieces.last.time;

  int lettersReadAt(Duration position) {
    ReadPiece last = const ReadPiece(0, Duration.zero);
    for (final piece in pieces) {
      if (position < piece.time) {
        final part = (position - last.time).inMilliseconds;
        final whole = (piece.time - last.time).inMilliseconds;
        final end = last.end + (piece.end - last.end) * part ~/ whole;
        final space = text.indexOf(RegExp(r'\s'), end);
        return space < 0 ? text.length : space;
      }
      last = piece;
    }
    return text.length;
  }

  factory MadeAudio.fromJson(String path, Map<String, Object?> json) {
    return MadeAudio(
      path: path,
      title: json['title'] as String,
      text: json['text'] as String,
      voiceId: json['voiceId'] as String,
      voiceName: json['voiceName'] as String,
      madeAt: DateTime.parse(json['madeAt'] as String),
      pieces: [
        for (final piece in json['pieces'] as List) ReadPiece.fromJson(piece),
      ],
    );
  }

  Map<String, Object?> toJson() => {
    'title': title,
    'text': text,
    'voiceId': voiceId,
    'voiceName': voiceName,
    'madeAt': madeAt.toIso8601String(),
    'pieces': pieces,
  };
}
