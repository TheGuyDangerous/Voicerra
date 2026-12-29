import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/utils/prepare_playing.dart';

import '../helpers/app_driver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('listening ends before something is played', () async {
    mockChannel('com.ryanheise.audio_session');
    int stops = 0;
    MicrophoneTurn.instance.use(() async => stops++);

    await preparePlaying();
    await preparePlaying();
    expect(stops, 1);
  });
}
