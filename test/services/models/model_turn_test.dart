import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';

class _Model extends LargeModel {
  final Completer<void> left = Completer();
  bool isAsked = false;

  @override
  Future<void> leave() {
    isAsked = true;
    return left.future;
  }
}

void main() {
  test('a large model waits until the other one has left', () async {
    final turn = ModelTurn();
    final speech = _Model();
    final voice = _Model();
    await turn.take(speech);
    await turn.take(speech);
    expect(speech.isAsked, isFalse);

    bool isLoaded = false;
    final loading = turn.take(voice).then((_) => isLoaded = true);
    await pumpEventQueue();
    expect(speech.isAsked, isTrue);
    expect(turn.isWanted, isTrue);
    expect(isLoaded, isFalse);
    expect(voice.isWaiting.value, isTrue);

    speech.left.completeError('broken');
    await loading;
    expect(isLoaded, isTrue);
    expect(voice.isWaiting.value, isFalse);
    expect(turn.isWanted, isFalse);
  });
}
