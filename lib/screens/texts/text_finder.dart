import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_search.dart';

class TextFinder with ChangeNotifier {
  final TextLibrary library;
  final TextEditingController field = TextEditingController();
  late final TextSearch _search = TextSearch(library);
  List<SavedText> _found = [];
  int _searches = 0;
  bool _isDisposed = false;

  TextFinder(this.library) {
    library.addListener(refresh);
  }

  bool get isSearching => field.text.trim().isNotEmpty;

  List<SavedText> get texts => isSearching ? _found : library.shown;

  Future<void> refresh() async {
    final search = ++_searches;
    final found = await _search.find(field.text);
    if (_isDisposed || search != _searches) return;
    _found = found;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    library.removeListener(refresh);
    field.dispose();
    super.dispose();
  }
}
