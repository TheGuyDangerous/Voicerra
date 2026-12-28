import 'dart:async';

class SteadyWork {
  static const Duration _pause = Duration(seconds: 2);

  Completer<void>? _over;
  Timer? _ending;

  Future<void>? get over => _over?.future;

  void start() {
    _ending?.cancel();
    _over ??= Completer();
  }

  void end() {
    _ending?.cancel();
    _ending = Timer(_pause, () {
      _over?.complete();
      _over = null;
    });
  }
}
