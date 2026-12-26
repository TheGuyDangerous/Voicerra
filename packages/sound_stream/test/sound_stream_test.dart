import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sound_stream/sound_stream.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = EventChannel('vn.casperpas.sound_stream');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockStreamHandler(channel, null));

  test('listening opens the microphone and cancelling releases it', () async {
    final events = <Object?>[];
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(
        onListen: (sampleRate, sink) {
          events.add(sampleRate);
          sink.success(Uint8List.fromList([1, 2, 3, 4]));
        },
        onCancel: (_) => events.add('released'),
      ),
    );

    final chunks = <Uint8List>[];
    final microphone = microphoneStream(sampleRate: 44100).listen(chunks.add);
    await pumpEventQueue();
    await microphone.cancel();
    await pumpEventQueue();

    expect(chunks, [
      [1, 2, 3, 4],
    ]);
    expect(events, [44100, 'released']);
  });

  test('a native failure arrives as an error', () async {
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(
        onListen: (_, sink) => sink.error(code: 'FailedToRecord'),
      ),
    );

    await expectLater(microphoneStream(), emitsError(isA<PlatformException>()));
  });
}
