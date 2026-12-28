import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/services/voice/m4a_box.dart';
import 'package:voicerra/services/voice/m4a_tags.dart';
import 'package:voicerra/services/voice/sound_file.dart';
import 'package:voicerra/services/voice/sound_levels.dart';
import 'package:voicerra/services/voice/wav_writer.dart';

const List<AudioTag> tags = [
  AudioTag(AudioTagKind.comment, 'Made by a machine'),
];

void main() {
  test('an M4A file still finds its sound after the tags', () {
    final table = makeBox('stco', [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 76]);
    final tracks = [
      'stbl',
      'minf',
      'mdia',
      'trak',
    ].fold(table, (box, name) => makeBox(name, box));
    final file = Uint8List.fromList([
      ...makeBox('ftyp', []),
      ...makeBox('moov', tracks),
      ...makeBox('mdat', utf8.encode('sound')),
    ]);

    final tagged = withM4aTags(file, tags);

    final at = tagged.length - 5;
    expect(utf8.decode(tagged.sublist(at)), 'sound');
    final text = latin1.decode(tagged);
    expect(text, contains('Made by a machine'));
    final entry = text.indexOf('stco') + 12;
    expect(ByteData.sublistView(tagged).getUint32(entry), at);
  });

  test('a WAV file keeps its sound and carries the tags', () async {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    final path = '${folder.path}/letter.wav';
    final writer = await WavWriter.open(path, 24000);
    await writer.add(Float32List.fromList([0.5, -0.5, 0.25]));
    await writer.close(tags: tags);

    final sound = await readSound(path);
    expect(sound.rate, 24000);
    expect(sound.samples, [
      for (final sample in [0.5, -0.5, 0.25]) closeTo(sample, 0.001),
    ]);
    expect(await levelsOfFile(path), [1, 1, 0.5].map((e) => closeTo(e, 0.01)));
    final bytes = File(path).readAsBytesSync();
    expect(latin1.decode(bytes), contains('Made by a machine'));
    final size = ByteData.sublistView(bytes).getUint32(4, Endian.little);
    expect(size, bytes.length - 8);
  });
}
