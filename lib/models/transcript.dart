import 'package:characters/characters.dart';
import 'package:voicerra/models/speech_update.dart';

class Transcript {
  static const int _paragraphLength = 400;
  static const int _lastLength = 32;

  final List<String> _paragraphs = [];
  String running = '';

  List<String> get paragraphs => [
    ..._paragraphs,
    if (running.isNotEmpty) running,
  ];

  List<String> get finished => List.of(_paragraphs);

  String get text => paragraphs.join('\n\n');
  bool get isEmpty => paragraphs.isEmpty;

  String get lastWords {
    if (isEmpty) return '';
    final characters = paragraphs.last.characters;
    return '${characters.takeLast(_lastLength)}'.trim();
  }

  void add(SpeechUpdate update) {
    for (final piece in update.pieces) {
      _addText(piece.text);
    }
    running = update.text;
  }

  void keepRunning() {
    if (running.isEmpty) return;
    _addText(running);
    running = '';
  }

  void restore(List<String> paragraphs) => _paragraphs.insertAll(0, paragraphs);

  void clear() {
    _paragraphs.clear();
    running = '';
  }

  void _addText(String text) {
    if (_paragraphs.isEmpty || _paragraphs.last.length > _paragraphLength) {
      _paragraphs.add(text);
    } else {
      _paragraphs.last = '${_paragraphs.last} $text';
    }
  }
}
