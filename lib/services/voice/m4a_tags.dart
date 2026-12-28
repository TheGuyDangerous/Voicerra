import 'dart:convert';
import 'dart:typed_data';

import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/services/voice/m4a_box.dart';

Uint8List withM4aTags(Uint8List file, List<AudioTag> tags) {
  final boxes = boxesOf(file);
  final movie = boxes.firstWhere((box) => box.name == 'moov');
  final audio = boxes.firstWhere((box) => box.name == 'mdat');
  final content = [
    for (final box in boxesOf(movie.content))
      if (box.name != 'udta') ...box.bytes,
    ..._tagBox(tags),
  ];
  final tagged = makeBox('moov', content);
  if (movie.start < audio.start) {
    _moveAudio(tagged, tagged.length - movie.bytes.length);
  }
  final result = BytesBuilder();
  for (final box in boxes) {
    result.add(box == movie ? tagged : box.bytes);
  }
  return result.takeBytes();
}

Uint8List _tagBox(List<AudioTag> tags) {
  final list = makeBox('ilst', [
    for (final tag in tags)
      ...makeBox(
        String.fromCharCode(0xA9) + tag.kind.m4aName,
        makeBox('data', [0, 0, 0, 1, 0, 0, 0, 0, ...utf8.encode(tag.text)]),
      ),
  ]);
  final handler = makeBox('hdlr', [
    ...List.filled(8, 0),
    ...'mdirappl'.codeUnits,
    ...List.filled(9, 0),
  ]);
  return makeBox('udta', makeBox('meta', [0, 0, 0, 0, ...handler, ...list]));
}

void _moveAudio(Uint8List box, int distance) {
  for (final child in boxesOf(Uint8List.sublistView(box, 8))) {
    if (const {'trak', 'mdia', 'minf', 'stbl'}.contains(child.name)) {
      _moveAudio(child.bytes, distance);
    }
    if (child.name != 'stco') continue;
    final table = ByteData.sublistView(child.content);
    for (int at = 8; at < table.lengthInBytes; at += 4) {
      table.setUint32(at, table.getUint32(at) + distance);
    }
  }
}
