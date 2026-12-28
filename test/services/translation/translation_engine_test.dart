import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

import '../../helpers/fake_translator.dart';

class _Speech extends LargeModel {
  Completer<void>? talk;

  @override
  Future<void>? get work => talk?.future;

  @override
  Future<void> leave() async {}
}

void main() {
  final models = <FakeTranslator>[];
  late TranslationEngine engine;

  setUp(() {
    models.clear();
    engine = TranslationEngine(
      file: () async => 'model.gguf',
      load: (_) async {
        final isFirst = models.isEmpty;
        models.add(FakeTranslator()..quickAnswers = isFirst ? 0 : 9);
        return models.last;
      },
    );
  });

  tearDown(() => engine.close());

  Future<String?> translate(String text, [TranslationStop? stop]) => engine
      .translate(text, language: 'Hindi', stop: stop ?? TranslationStop());

  test('stops in the middle of a sentence and goes on with others', () async {
    final stop = TranslationStop();
    final first = translate('One.', stop);
    final second = translate('Two.');
    await pumpEventQueue();
    expect(models.single.asked, ['One.']);

    models.single.quickAnswers = 9;
    stop.stop();
    expect(await first, isNull);
    expect(await second, 'Hindi: Two.');
  });

  test('makes room for listening at once and repeats the sentence', () async {
    final words = translate('One.');
    await pumpEventQueue();

    await ModelTurn.instance.take(_Speech());
    expect(models.first.stops, 1);
    expect(models.first.isClosed, isTrue);
    expect(await words, 'Hindi: One.');
    expect(models, hasLength(2));
  });

  test('waits until a long reading is over and then loads once', () async {
    final talk = Completer<void>();
    final speech = _Speech()..talk = talk;
    final words = translate('One.');
    await pumpEventQueue();
    await ModelTurn.instance.take(speech);
    await pumpEventQueue();
    expect((models.length, engine.isWaiting.value), (1, true));

    speech.talk = null;
    talk.complete();
    expect(await words, 'Hindi: One.');
    expect((models.length, engine.isWaiting.value), (2, false));
  });

  test('a sentence that was stopped early never loads the model', () async {
    final stop = TranslationStop()..stop();
    expect(await translate('One.', stop), isNull);
    expect(models, isEmpty);
  });
}
