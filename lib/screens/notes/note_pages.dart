import 'package:material_ui/material_ui.dart';

class NotePages extends NavigatorObserver with ChangeNotifier {
  static final NotePages instance = NotePages();

  final Set<Route<Object?>> _open = {};
  bool isInNotes = false;

  bool get isOpen => _open.isNotEmpty;

  void close() => navigator?.popUntil((route) => route.isFirst);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (!isInNotes || previousRoute == null || route is! TransitionRoute) {
      return;
    }
    _open.add(route);
    notifyListeners();
    route.completed.whenComplete(() {
      _open.remove(route);
      notifyListeners();
    }).ignore();
  }
}
