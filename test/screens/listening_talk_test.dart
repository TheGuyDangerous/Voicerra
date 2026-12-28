import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_reply.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/screens/home/listening_talk.dart';
import 'package:voicerra/services/speech/speech_session.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/text_writer.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_texts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('sound after the end is not kept for the next start', () async {
    final folder = mockSupportFolder();
    final talk = ListeningTalk(TextWriter(TextLibrary(FakeTexts())));
    final session = talk.follow(
      SpeechSession(1, (_) {}),
      onChanged: () {},
      onError: () {},
      onDone: () {},
    );
    const update = SpeechUpdate(position: Duration.zero, text: 'Dear');
    session.take(const SpeechReply(1, update: update));
    await pumpEventQueue();

    talk.hear(Uint8List(2 * 32000));
    await talk.finish();
    talk.hear(Uint8List(2 * 32000));
    await Future<void>.delayed(const Duration(milliseconds: 500));

    expect(Directory('${folder.path}/listening').listSync(), isEmpty);
  });
}
