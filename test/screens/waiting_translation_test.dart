import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/services/models/large_model.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';
import '../helpers/real_texts.dart';

class _LongReading extends LargeModel {
  Completer<void>? reading = Completer();

  @override
  Future<void>? get work => reading?.future;

  @override
  Future<void> leave() async {}

  void end() {
    reading?.complete();
    reading = null;
  }
}

void main() {
  const wakelock =
      'dev.flutter.pigeon.wakelock_plus_platform_interface'
      '.WakelockPlusApi.toggle';

  for (final look in Look.values) {
    testWidgets('${look.label} shows the text while it waits', (tester) async {
      final toggles = <List<int>>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMessageHandler(wakelock, (message) async {
        toggles.add(message!.buffer.asUint8List());
        return const StandardMessageCodec().encodeMessage([null]);
      });
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final home = HomeDriver(texts: FakeTexts());
      final text = await saveText(home.library, ['Good morning.']);
      await home.translation.choose(translationLanguageOf('hi'));
      final voice = _LongReading();
      await ModelTurn.instance.take(voice);

      final screen = TextScreen(text: text, live: home.translation);
      await pumpScreen(tester, screen, look: look, size: const Size(360, 640));
      await tester.pumpAndSettle();
      expect(find.text('Waiting'), findsOneWidget);
      expect(find.text('Good morning.'), findsOneWidget);
      expect(home.translator.asked, isEmpty);
      expect(toggles, hasLength(1));

      voice.end();
      await tester.pumpAndSettle();
      expect(find.text('Waiting'), findsNothing);
      expect(find.text('Hindi: Good morning.'), findsOneWidget);
      expect(toggles.last, isNot(toggles.first));
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 11));
    });
  }
}
