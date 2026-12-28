import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/services/voice/live_parts.dart';
import 'package:voicerra/services/voice/sound_writer.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('two texts read at once keep their own sound', () async {
    final folder = mockSupportFolder();

    Future<(LiveParts, File)> read(String name, int samples) async {
      final writer = SoundWriter('${folder.path}/$name.wav');
      await writer.add(Sound(Float32List(samples), 24000));
      final parts = LiveParts()..add(writer.path, writer.length);
      return (parts, await parts.cut());
    }

    final (parts, first) = await read('first', 24000);
    final length = first.lengthSync();
    final (_, second) = await read('second', 48000);
    expect(first.lengthSync(), length);

    parts.close();
    await pumpEventQueue();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(first.existsSync(), isFalse);
    expect(second.existsSync(), isTrue);
  });
}
