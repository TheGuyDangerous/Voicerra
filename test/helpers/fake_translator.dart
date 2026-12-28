import 'dart:async';

import 'package:voicerra/services/translation/loaded_translator.dart';

class FakeTranslator implements LoadedTranslator {
  final List<String> asked = [];
  int quickAnswers = 1000;
  bool isBroken = false;
  bool isClosed = false;
  int stops = 0;
  Completer<void>? _wait;

  @override
  Future<String> translate(String text, {required String language}) async {
    asked.add(text);
    if (isBroken) throw StateError('broken');
    if (asked.length > quickAnswers) await (_wait = Completer()).future;
    return '$language: ${text.trim()}';
  }

  @override
  void stop() {
    stops++;
    _wait?.complete();
    _wait = null;
  }

  @override
  Future<void> close() async => isClosed = true;
}
