import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_voice.dart';

const String text =
    'Dear Nani, my train reaches Lucknow at nine in the evening. '
    'Please do not wait for me with dinner, I will bring the mangoes.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late FakeVoice engine;
  late AudioMaker maker;
  final order = VoiceOrder(
    title: 'Letter',
    text: text,
    language: 'en',
    voice: readyVoices.first,
  );

  setUp(() {
    folder = mockSupportFolder();
    engine = FakeVoice();
    maker = AudioMaker(engine);
  });

  test('reads sentence by sentence and keeps the audio', () async {
    final audio = await maker.make(order, VoiceKind.ready);

    expect(engine.lines, hasLength(2));
    expect(audio!.length, const Duration(milliseconds: 2500));
    expect(audio.lettersReadAt(const Duration(milliseconds: 1250)), 66);
    expect(maker.isMaking, isFalse);
    final kept = await const MadeAudioStore().list();
    expect(kept.single.text, text);
    expect(kept.single.length, audio.length);

    await const MadeAudioStore().delete(kept.single);
    expect(Directory('${folder.path}/made').listSync(), isEmpty);
  });

  test('makes nothing when it is stopped while it writes', () async {
    engine.onRead = () async {
      if (engine.lines.length == 2) Timer.run(maker.stop);
    };

    expect(await maker.make(order, VoiceKind.ready), isNull);
    expect(maker.isMaking, isFalse);
    expect(Directory('${folder.path}/made').listSync(), isEmpty);
  });

  test('leaves nothing behind when it is stopped', () async {
    engine.onRead = () async => maker.stop();

    expect(await maker.make(order, VoiceKind.ready), isNull);
    expect(engine.lines, hasLength(1));
    expect(Directory('${folder.path}/made').listSync(), isEmpty);
  });

  test('leaves nothing behind when a sentence fails', () async {
    engine.onRead = () async {
      if (engine.lines.length == 2) throw StateError('no memory');
    };

    await expectLater(maker.make(order, VoiceKind.ready), throwsStateError);
    expect(maker.isMaking, isFalse);
    expect(Directory('${folder.path}/made').listSync(), isEmpty);
  });
}
