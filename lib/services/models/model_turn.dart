import 'package:voicerra/services/models/large_model.dart';

class ModelTurn {
  static ModelTurn instance = ModelTurn();

  LargeModel? _loaded;
  Future<void> _queue = Future.value();
  int _waiting = 0;

  bool get isWanted => _waiting > 0;
  bool get isFree => !isWanted && _loaded?.work == null;

  Future<void> take(LargeModel model) {
    _waiting++;
    model.isWaiting.value = true;
    return _queue = _queue.then((_) => _swap(model));
  }

  Future<void> untilQuiet(LargeModel model) async {
    while (isWanted || (_loaded != model && _loaded?.work != null)) {
      await _queue;
      await _loaded?.work;
    }
  }

  Future<void> _swap(LargeModel model) async {
    try {
      if (_loaded != model) await _loaded?.leave();
    } catch (_) {
    } finally {
      _loaded = model;
      model.isWaiting.value = false;
      _waiting--;
    }
  }
}
