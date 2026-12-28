import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

void main() {
  test('says when the engine cannot start', () async {
    final engine = SpeechEngine(folder: () async => '', library: '/missing');

    await expectLater(engine.listen().updates, emitsError(anything));
    await expectLater(engine.listen().updates, emitsError(anything));
    await engine.close();
  });
}
