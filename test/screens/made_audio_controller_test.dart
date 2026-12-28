import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/screens/voice/made_audio_controller.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_pieces.dart';
import '../helpers/fake_voice.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('leaving the page while it trims opens no player', () async {
    mockSupportFolder();
    final pieces = FakePieces();
    final order = VoiceOrder(
      title: 'Letter',
      text: 'Please do not wait for me with the dinner tonight.',
      language: 'en',
      voice: readyVoices.first,
    );
    final made = await AudioMaker(FakeVoice()).make(order, VoiceKind.ready);
    final controller = MadeAudioController(made!);
    const end = Duration(milliseconds: 1100);

    final trim = controller.trim(Duration.zero, end);
    controller.dispose();
    await trim;
    await controller.open();

    expect(pieces.calls, isEmpty);
    expect(controller.player.isPlaying, isFalse);
    expect((await const MadeAudioStore().list()).single.length, end);
  });
}
