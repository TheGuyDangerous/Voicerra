import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/voice/own_voice_screen.dart';
import 'package:voicerra/screens/voice/sample_reading.dart';
import 'package:voicerra/widgets/common/read_text.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/fake_engine.dart';
import '../helpers/fake_microphone.dart';
import '../helpers/installed_model.dart';

void main() {
  late FakeEngine engine;
  late FakeMicrophone microphone;
  late Directory folder;

  Uint8List tone(int level) {
    final audio = ByteData(SampleReading.rate);
    for (int i = 0; i < SampleReading.rate ~/ 2; i++) {
      audio.setInt16(i * 2, i.isEven ? level : -level, Endian.little);
    }
    return audio.buffer.asUint8List();
  }

  Future<void> read(WidgetTester tester, String Function(String) heard) async {
    folder = mockSupportFolder();
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 1});
    engine = FakeEngine();
    microphone = FakeMicrophone();
    final screen = OwnVoiceScreen(
      engine: engine,
      microphone: microphone,
      downloads: fakeModels(isReady: true),
    );
    await pumpScreen(tester, screen);
    final sentence = tester.widget<ReadText>(find.byType(ReadText)).text;
    await tester.tap(find.byTooltip('Start reading').first);
    await tester.pumpAndSettle();
    for (int half = 0; half < 20; half++) {
      microphone.send(tone(half % 4 == 3 ? 10 : 4000));
    }
    await tester.tap(find.byTooltip('Finish'));
    engine.finishPiece(heard(sentence));
    engine.end();
    await pumpFiles(tester);
  }

  testWidgets('a voice is made by reading the sentence', (tester) async {
    await read(tester, (sentence) => sentence.toLowerCase());

    expect(microphone.isOpen, isFalse);
    expect(File('${folder.path}/voices/My voice.wav').existsSync(), isTrue);
  });

  testWidgets('other words make no voice', (tester) async {
    await read(tester, (_) => 'This is my own voice, please copy it');

    expect(find.textContaining('did not hear the whole text'), findsOneWidget);
    expect(Directory('${folder.path}/voices').existsSync(), isFalse);
  });
}
