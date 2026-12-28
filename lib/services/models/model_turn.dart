import 'package:voicerra/services/models/large_model.dart';

class ModelTurn {
  static final ModelTurn instance = ModelTurn();

  LargeModel? _loaded;
  Future<void> _queue = Future.value();
  int _waiting = 0;

  bool get isWanted => _waiting > 0;

  Future<void> take(LargeModel model) {
    _waiting++;
    return _queue = _queue.then((_) => _swap(model));
  }

  Future<void> _swap(LargeModel model) async {
    try {
      if (_loaded != model) await _loaded?.leave();
    } catch (_) {
    } finally {
      _loaded = model;
      _waiting--;
    }
  }
}
