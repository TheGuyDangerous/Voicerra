import 'package:voicerra/models/recording.dart';
import 'package:voicerra/services/recordings/recording_library.dart';

class RecordingSearch {
  final RecordingLibrary library;
  final Map<int, String> _words = {};

  RecordingSearch(this.library) {
    library.texts.addListener(_words.clear);
  }

  Future<List<Recording>> find(String input) async {
    final words = input.trim().toLowerCase();
    if (words.isEmpty) return library.recordings;
    final found = <Recording>[];
    for (final recording in library.recordings.toList()) {
      final isFound =
          recording.title.toLowerCase().contains(words) ||
          (await _wordsOf(recording)).contains(words);
      if (isFound) found.add(recording);
    }
    return found;
  }

  Future<String> _wordsOf(Recording recording) async {
    final text = library.textOf(recording);
    if (text == null) return '';
    final known = _words[text.id];
    if (known != null) return known;
    final pieces = await library.texts.piecesOf(text);
    final words = pieces.map((piece) => piece.text).join(' ').toLowerCase();
    return _words[text.id] = words;
  }

  void dispose() => library.texts.removeListener(_words.clear);
}
