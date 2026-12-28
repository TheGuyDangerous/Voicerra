import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/read_piece.dart';

class MadeAudio {
  final String path;
  final String title;
  final String text;
  final String voiceId;
  final String voiceName;
  final DateTime madeAt;
  final int bytes;
  final List<ReadPiece> pieces;

  const MadeAudio({
    required this.path,
    required this.title,
    required this.text,
    required this.voiceId,
    required this.voiceName,
    required this.madeAt,
    required this.bytes,
    required this.pieces,
  });

  Duration get length => pieces.last.time;

  int sizeAs(AudioFormat format) =>
      format.sizeOf(length: length, wavBytes: bytes);

  int lettersReadAt(Duration position) {
    if (position == Duration.zero) return text.length;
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

  MadeAudio trimmed(
    Duration start,
    Duration end, {
    required String path,
    required int bytes,
  }) {
    final first = pieces.indexWhere((piece) => piece.time > start);
    final last = pieces.indexWhere((piece) => piece.time >= end);
    final letters = first == 0 ? 0 : pieces[first - 1].end;
    return MadeAudio(
      path: path,
      title: title,
      text: text.substring(letters, pieces[last].end),
      voiceId: voiceId,
      voiceName: voiceName,
      madeAt: madeAt,
      bytes: bytes,
      pieces: [
        for (final piece in pieces.sublist(first, last))
          ReadPiece(piece.end - letters, piece.time - start),
        ReadPiece(pieces[last].end - letters, end - start),
      ],
    );
  }

  factory MadeAudio.fromJson(String path, Map<String, Object?> json) {
    return MadeAudio(
      path: path,
      title: json['title'] as String,
      text: json['text'] as String,
      voiceId: json['voiceId'] as String,
      voiceName: json['voiceName'] as String,
      madeAt: DateTime.parse(json['madeAt'] as String),
      bytes: json['bytes'] as int,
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
    'bytes': bytes,
    'pieces': pieces,
  };
}
