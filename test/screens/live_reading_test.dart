import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/screens/voice/live_reading.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/services/voice/sound_writer.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_pieces.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const second = Duration(milliseconds: 1250);
  late Directory folder;
  late FakePieces pieces;
  late LiveReading live;
  late SoundWriter writer;

  setUp(() {
    folder = mockSupportFolder();
    pieces = FakePieces();
    live = LiveReading()..begin();
    writer = SoundWriter('${folder.path}/made.wav');
    addTearDown(live.dispose);
  });

  Future<void> make() async {
    final samples = Float32List(24000)..fillRange(0, 24000, 0.2);
    await writer.add(Sound(samples, 24000));
    live.add(writer.path, writer.length);
  }

  test('plays the first part of a file that is still written', () async {
    await make();
    await pieces.untilLoaded(1);

    expect(pieces.calls, contains('play'));
    final piece = File('${folder.path}/reading-made.wav');
    expect(piece.lengthSync(), 44 + 30000 * 2);
  });

  test('waits for a slow part and goes on by itself', () async {
    await make();
    await pieces.untilLoaded(1);
    await pieces.end();
    expect(live.isOn, isTrue);
    expect(pieces.loads, 1);

    await make();
    await pieces.untilLoaded(2);
    expect(live.isPaused, isFalse);
  });

  test('hands over at the end of a sentence', () async {
    await make();
    await make();
    await pieces.untilLoaded(1);
    Duration? place;
    live.handOver().then((next) => place = next).ignore();
    await pumpEventQueue();
    expect(place, isNull);

    await pieces.end();
    expect(place, second);
    expect(pieces.loads, 1);
    expect(live.isOn, isFalse);
  });

  test('hands over at once when it is paused', () async {
    await make();
    await pieces.untilLoaded(1);
    live.pause();
    await make();

    expect(await live.handOver(), lessThan(second));
    expect(live.isPaused, isTrue);
  });

  test('a stop ends the wait', () async {
    await make();
    await pieces.untilLoaded(1);
    final place = live.handOver();
    live.stop();

    expect(await place, isNull);
    expect(live.isOn, isFalse);
  });

  test('stays silent while the Recorder records', () async {
    MicrophoneTurn.instance.isRecording = true;
    addTearDown(() => MicrophoneTurn.instance.isRecording = false);
    await make();
    await Future<void>.delayed(const Duration(milliseconds: 300));

    expect(pieces.calls, isNot(contains('play')));
    expect(await live.handOver(), Duration.zero);
  });
}
