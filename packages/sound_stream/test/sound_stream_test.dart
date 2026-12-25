import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sound_stream/sound_stream.dart';

const _channelName = 'vn.casperpas.sound_stream:methods';
const _channel = MethodChannel(_channelName);
const _codec = StandardMethodCodec();

/// Simulates the native side calling `platformEvent` on the Dart side.
Future<void> _sendPlatformEvent(String name, Object? data) async {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  await messenger.handlePlatformMessage(
    _channelName,
    _codec.encodeMethodCall(
      MethodCall('platformEvent', <String, Object?>{
        'name': name,
        'data': data,
      }),
    ),
    (_) {},
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final calls = <MethodCall>[];

  setUp(() {
    calls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          calls.add(call);
          return true;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  group('RecorderStream', () {
    test('is a singleton', () {
      expect(identical(RecorderStream(), RecorderStream()), isTrue);
      expect(identical(SoundStream().recorder, RecorderStream()), isTrue);
    });

    test('initialize forwards sample rate and log flag', () async {
      await RecorderStream().initialize(sampleRate: 44100, showLogs: true);

      expect(calls.single.method, 'initializeRecorder');
      expect(calls.single.arguments, {'sampleRate': 44100, 'showLogs': true});
    });

    test('start and stop map to the native methods', () async {
      await RecorderStream().start();
      await RecorderStream().stop();

      expect(calls.map((c) => c.method), ['startRecording', 'stopRecording']);
    });

    test('recorderStatus events are mapped to SoundStreamStatus', () async {
      final recorder = RecorderStream();
      final statuses = <SoundStreamStatus>[];
      final sub = recorder.status.listen(statuses.add);

      await _sendPlatformEvent('recorderStatus', 'Playing');
      await _sendPlatformEvent('recorderStatus', 'Stopped');
      await _sendPlatformEvent('recorderStatus', 'SomethingNew');
      await pumpEventQueue();

      expect(statuses, [
        SoundStreamStatus.Playing,
        SoundStreamStatus.Stopped,
        SoundStreamStatus.Unset,
      ]);
      await sub.cancel();
    });

    test(
      'dataPeriod events reach the audio stream, empty chunks do not',
      () async {
        final recorder = RecorderStream();
        final chunks = <Uint8List>[];
        final sub = recorder.audioStream.listen(chunks.add);

        await _sendPlatformEvent(
          'dataPeriod',
          Uint8List.fromList([1, 2, 3, 4]),
        );
        await _sendPlatformEvent('dataPeriod', Uint8List(0));
        await pumpEventQueue();

        expect(chunks, [
          [1, 2, 3, 4],
        ]);
        await sub.cancel();
      },
    );
  });

  group('PlayerStream', () {
    test('writeChunk sends PCM data to the native player', () async {
      final data = Uint8List.fromList([9, 8, 7, 6]);
      await PlayerStream().writeChunk(data);

      expect(calls.single.method, 'writeChunk');
      expect((calls.single.arguments as Map)['data'], data);
    });

    test('playerStatus events are mapped to SoundStreamStatus', () async {
      final statuses = <SoundStreamStatus>[];
      final sub = PlayerStream().status.listen(statuses.add);

      await _sendPlatformEvent('playerStatus', 'Initialized');
      await pumpEventQueue();

      expect(statuses, [SoundStreamStatus.Initialized]);
      await sub.cancel();
    });
  });
}
