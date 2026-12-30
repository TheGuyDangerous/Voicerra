import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/utils/languages_of.dart';

class Transcript {
  final List<SpeechPiece> pieces = [];
  Duration length = Duration.zero;
  String running = '';
  String _runningLanguage = '';

  bool get isEmpty => pieces.isEmpty && running.isEmpty;

  String get words => allPieces.map((piece) => piece.text).join(' ');

  String get language {
    if (_runningLanguage.isNotEmpty) return _runningLanguage;
    final known = pieces.where((piece) => piece.language.isNotEmpty);
    return known.isEmpty ? '' : known.last.language;
  }

  List<String> get languages => languagesOf(allPieces);

  List<SpeechPiece> get allPieces => [
    ...pieces,
    if (running.isNotEmpty)
      SpeechPiece(
        text: running,
        start: pieces.isEmpty ? Duration.zero : pieces.last.end,
        end: length,
        language: _runningLanguage,
      ),
  ];

  void add(SpeechUpdate update, {Duration offset = Duration.zero}) {
    pieces.addAll(update.pieces.map((piece) => piece.moved(offset)));
    length = update.position + offset;
    running = update.text;
    _runningLanguage = update.language;
  }

  void keepRunning() {
    pieces.addAll(allPieces.skip(pieces.length).toList());
    running = '';
  }
}
