import 'package:voicerra/models/recording.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/texts/text_search.dart';

class RecordingSearch {
  final RecordingLibrary library;
  late final TextSearch _texts = TextSearch(library.texts);

  RecordingSearch(this.library);

  Future<List<Recording>> find(String input) async {
    final words = input.trim().toLowerCase();
    if (words.isEmpty) return library.recordings;
    final found = <Recording>[];
    for (final recording in library.recordings.toList()) {
      final text = library.textOf(recording);
      final isFound =
          recording.title.toLowerCase().contains(words) ||
          (text != null && await _texts.hasWords(text, words));
      if (isFound) found.add(recording);
    }
    return found;
  }
}
