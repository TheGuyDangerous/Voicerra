import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/sound_file.dart';
import 'package:voicerra/services/voice/trim_made_audio.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_voice.dart';

const String first = 'My train reaches Lucknow at nine in the evening. ';
const String second = 'Please do not wait for me with the dinner tonight.';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('cuts sound and text and keeps the mark of the machine', () async {
    mockSupportFolder();
    final order = VoiceOrder(
      title: 'Letter',
      text: '$first$second',
      language: 'en',
      voice: readyVoices.first,
    );
    final made = await AudioMaker(FakeVoice()).make(order, VoiceKind.ready);
    const start = Duration(milliseconds: 1500);

    final next = await trimMadeAudio(made!, start, const Duration(seconds: 9));

    expect(next.text, second);
    expect(next.length, const Duration(seconds: 1));
    expect(next.bytes, 48000);
    expect(next.lettersReadAt(const Duration(seconds: 1)), second.length);
    expect((await readSound(next.path)).samples, hasLength(24000));
    final bytes = File(next.path).readAsBytesSync();
    expect(latin1.decode(bytes), contains('Made by a machine with Voicerra'));
    final size = ByteData.sublistView(bytes).getUint32(4, Endian.little);
    expect(size, bytes.length - 8);
    final kept = (await const MadeAudioStore().list()).single;
    expect(kept.length, next.length);
    expect(kept.text, second);
    expect(File(made.path).existsSync(), isFalse);
  });

  test('a cut inside a sentence keeps its words', () async {
    mockSupportFolder();
    final order = VoiceOrder(
      title: 'Letter',
      text: second,
      language: 'en',
      voice: readyVoices.first,
    );
    final made = await AudioMaker(FakeVoice()).make(order, VoiceKind.ready);
    const start = Duration(milliseconds: 100);

    final next = await trimMadeAudio(made!, start, const Duration(seconds: 1));

    expect(next.text, second);
    expect(next.length, const Duration(milliseconds: 900));
  });
}
