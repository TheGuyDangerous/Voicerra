import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/services/recordings/recording_library.dart';
import 'package:voicerra/services/recordings/recording_search.dart';

class RecordingFinder with ChangeNotifier {
  final RecordingLibrary library;
  final TextEditingController field = TextEditingController();
  late final RecordingSearch _search = RecordingSearch(library);
  List<Recording> _found = [];
  int _searches = 0;
  bool isReady = false;
  bool _isDisposed = false;

  RecordingFinder(this.library) {
    library.addListener(_refresh);
  }

  bool get isEmpty => isReady && library.recordings.isEmpty;

  List<Recording> get recordings =>
      field.text.trim().isEmpty ? library.recordings : _found;

  Future<void> load() async {
    try {
      await library.load();
    } finally {
      isReady = true;
      await _refresh();
    }
  }

  void look(String words) => _refresh();

  void clear() {
    field.clear();
    _refresh();
  }

  Future<void> _refresh() async {
    if (_isDisposed) return;
    final search = ++_searches;
    final found = await _search.find(field.text);
    if (_isDisposed || search != _searches) return;
    _found = found;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    library.removeListener(_refresh);
    _search.dispose();
    field.dispose();
    super.dispose();
  }
}
