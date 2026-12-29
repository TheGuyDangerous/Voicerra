import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/text_translation.dart';

import '../../helpers/translation_driver.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final hindi = translationLanguageOf('hi')!;
  late TranslationDriver driver;

  setUp(() async => driver = await TranslationDriver.start());

  test('says in plain words that it stopped', () async {
    driver.model.isBroken = true;
    final translation = driver.open();
    await translation.choose(hindi);
    expect(translation.error, TextTranslation.failed);
    expect(translation.isWorking, isFalse);
  });

  test('rests on an iPhone while the app is hidden', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final translation = await driver.stuckAfterOne();
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await pumpEventQueue();
    expect((driver.model.stops, driver.model.asked.length), (1, 2));

    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await driver.untilDone(translation, 2);
    expect(translation.isComplete, isTrue);
  });
}
