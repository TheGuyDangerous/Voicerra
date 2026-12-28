import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/resampler.dart';
import 'package:voicerra/services/speech/wav_samples.dart';

class RecordingReader {
  final RandomAccessFile _file;
  final WavHeader _header;
  final Resampler _resampler;
  int _done = 0;

  RecordingReader._(this._file, this._header)
    : _resampler = Resampler(_header.sampleRate);

  static Future<RecordingReader> open(String path) async {
    final file = await File(path).open();
    try {
      final header = await WavHeader.read(file);
      if (header.sampleRate < 1 || header.channels < 1) throw WavHeader.notWav;
      return RecordingReader._(file, header);
    } catch (_) {
      await file.close();
      rethrow;
    }
  }

  Duration get length => Duration(
    milliseconds:
        _header.audioLength ~/ _header.frameSize * 1000 ~/ _header.sampleRate,
  );

  Future<Float32List?> next() async {
    final wanted = _header.sampleRate ~/ 2 * _header.frameSize;
    final left = _header.audioLength - _done;
    await _file.setPosition(_header.audioStart + _done);
    final audio = await _file.read(min(wanted, left));
    if (audio.length < _header.frameSize) return null;
    _done += audio.length;
    return _resampler.convert(monoSamples(audio, _header));
  }

  Future<void> close() => _file.close();
}
