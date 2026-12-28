import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/models/wav_header.dart';

Uint8List wavTags(List<AudioTag> tags) {
  if (tags.isEmpty) return Uint8List(0);
  final info = BytesBuilder()..add('INFO'.codeUnits);
  for (final tag in tags) {
    final text = [...utf8.encode(tag.text), 0];
    info
      ..add(tag.kind.wavName.codeUnits)
      ..add(WavHeader.sizeField(text.length))
      ..add(text);
    if (text.length.isOdd) info.addByte(0);
  }
  final chunk = BytesBuilder()
    ..add('LIST'.codeUnits)
    ..add(WavHeader.sizeField(info.length))
    ..add(info.takeBytes());
  return chunk.takeBytes();
}

Future<void> writeWavTags(RandomAccessFile file, List<AudioTag> tags) async {
  await file.setPosition(await file.length());
  await file.writeFrom(wavTags(tags));
  final length = await file.length();
  await file.setPosition(4);
  await file.writeFrom(WavHeader.sizeField(length - 8));
}
