import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/translation/loaded_translator.dart';

class TranslationEngine extends LargeModel {
  static const Duration _idleTime = Duration(seconds: 10);

  final Future<String> Function() file;
  final Future<LoadedTranslator> Function(String path) load;
  final ValueNotifier<bool> isWaiting = ValueNotifier(false);
  LoadedTranslator? _model;
  Completer<void>? _busy;
  Future<void> _queue = Future.value();
  Future<void> _closing = Future.value();
  Timer? _idle;
  bool _isCut = false;

  TranslationEngine({required this.file, this.load = LoadedTranslator.load});

  Future<String?> translate(
    String text, {
    required String language,
    required TranslationStop stop,
  }) {
    final words = _queue.then((_) => _translate(text, language, stop));
    _queue = words.then((_) {}, onError: (_) {});
    return words;
  }

  @override
  Future<void> leave() async {
    _isCut = true;
    _model?.stop();
    await _busy?.future;
    await close();
  }

  Future<void> close() {
    _idle?.cancel();
    final model = _model;
    _model = null;
    return model == null ? _closing : _closing = model.close();
  }

  Future<String?> _translate(
    String text,
    String language,
    TranslationStop stop,
  ) async {
    while (!stop.isStopped) {
      final words = await _try(text, language, stop);
      if (words != null) return words;
    }
    return null;
  }

  Future<String?> _try(
    String text,
    String language,
    TranslationStop stop,
  ) async {
    _idle?.cancel();
    if (ModelTurn.instance.isWanted) await close();
    if (_model == null) {
      isWaiting.value = true;
      await ModelTurn.instance.untilQuiet(this);
      isWaiting.value = false;
      if (stop.isStopped) return null;
      await ModelTurn.instance.take(this);
      await _closing.catchError((_) {});
    }
    final busy = _busy = Completer();
    _isCut = false;
    try {
      if (stop.isStopped) return null;
      final model = _model ??= await load(await file());
      if (stop.isStopped || _isCut) return null;
      stop.onStop = model.stop;
      final words = await model.translate(text, language: language);
      return stop.isStopped || _isCut ? null : words;
    } finally {
      stop.onStop = null;
      _busy = null;
      busy.complete();
      _idle = Timer(_idleTime, close);
    }
  }
}
