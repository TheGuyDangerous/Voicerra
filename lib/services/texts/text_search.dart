import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/services/texts/text_library.dart';

class TextSearch {
  final TextLibrary library;
  final Expando<String> _words = Expando();

  TextSearch(this.library);

  Future<List<SavedText>> find(String input) async {
    final words = input.trim().toLowerCase();
    if (words.isEmpty) return library.shown;
    final found = <SavedText>[];
    for (final text in library.texts.toList()) {
      if (await hasWords(text, words)) found.add(text);
    }
    return found;
  }

  Future<bool> hasWords(SavedText text, String words) async {
    if (text.title.toLowerCase().contains(words)) return true;
    final known = _words[text] ??= await _read(text);
    return known.contains(words);
  }

  Future<String> _read(SavedText text) async {
    final pieces = await library.piecesOf(text);
    return pieces.map((piece) => piece.text).join(' ').toLowerCase();
  }
}
