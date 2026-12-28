import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/translation_languages.dart';

import '../../helpers/translation_driver.dart';

void main() {
  final hindi = translationLanguageOf('hi')!;
  final french = translationLanguageOf('fr')!;
  late TranslationDriver driver;

  setUp(() async => driver = await TranslationDriver.start());

  test('keeps the times, the original and what is finished', () async {
    final first = driver.open();
    await first.choose(hindi);
    expect(wordsOf(first), ['Hindi: One.', 'Hindi: Two.']);
    expect(first.pieces.last.start, const Duration(seconds: 1));
    expect((first.isComplete, first.isWorking), (true, false));
    first.show(isTranslated: false);
    expect(wordsOf(first), ['One.', 'Two.']);

    final again = await driver.reopen();
    expect((again.started.single, again.isShown), (hindi, false));
    again.show(isTranslated: true);
    expect(wordsOf(again), ['Hindi: One.', 'Hindi: Two.']);
    expect(driver.model.asked, ['One.', 'Two.']);
  });

  test('goes on where it was cancelled', () async {
    final translation = await driver.stuckAfterOne();
    expect(translation.isWorking, isTrue);
    translation.cancel();
    expect(translation.isWorking, isFalse);
    expect(wordsOf(translation), ['Hindi: One.', 'Two.']);

    await translation.choose(hindi);
    expect(wordsOf(translation), ['Hindi: One.', 'Hindi: Two.']);
    expect(driver.model.asked, ['One.', 'Two.', 'Two.']);
  });

  test('another language takes over at once', () async {
    final translation = await driver.stuckAfterOne();
    await translation.choose(french);
    expect(wordsOf(translation), ['French: One.', 'French: Two.']);
  });
}
