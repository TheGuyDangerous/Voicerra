import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:voicerra/models/wav_header.dart';

const int _mostBytes = 256 * 1024;

Future<void> writeTrimmedWav(
  String path,
  String target, {
  required Duration start,
  required Duration end,
}) => Isolate.run(() => _write(path, target, start, end));

Future<void> _write(
  String path,
  String target,
  Duration start,
  Duration end,
) async {
  final source = await File(path).open();
  final copy = await File(target).open(mode: FileMode.write);
  try {
    final header = await WavHeader.read(source);
    final first = _byteAt(start, header);
    final length = _byteAt(end, header) - first;
    if (length <= 0) throw ArgumentError('nothing is left');
    await copy.writeFrom(WavHeader.build(header.format, length));
    await source.setPosition(header.audioStart + first);
    for (int left = length; left > 0;) {
      final audio = await source.read(min(left, _mostBytes));
      if (audio.isEmpty) throw FileSystemException('ended early', path);
      await copy.writeFrom(audio);
      left -= audio.length;
    }
    await copy.flush();
  } catch (_) {
    await File(target).delete();
    rethrow;
  } finally {
    await source.close();
    await copy.close();
  }
}

int _byteAt(Duration time, WavHeader header) {
  final frame = time.inMicroseconds * header.sampleRate ~/ 1000000;
  final frames = header.audioLength ~/ header.frameSize;
  return frame.clamp(0, frames) * header.frameSize;
}
