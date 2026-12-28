import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/voice/wav_tags.dart';

class WavWriter {
  final RandomAccessFile _file;
  final Uint8List _format;
  int _audioLength = 0;

  WavWriter._(this._file, this._format);

  static Future<WavWriter> open(String path, int rate) async {
    final file = await File(path).open(mode: FileMode.write);
    final format = WavHeader.pcmFormat(rate);
    await file.writeFrom(WavHeader.build(format, 0));
    return WavWriter._(file, format);
  }

  Future<void> add(Float32List samples) async {
    final audio = pcmOf(samples);
    _audioLength += audio.length;
    await _file.writeFrom(audio);
  }

  Future<void> close({List<AudioTag> tags = const []}) async {
    await _file.writeFrom(wavTags(tags));
    final length = await _file.position();
    await _file.setPosition(0);
    await _file.writeFrom(WavHeader.build(_format, _audioLength));
    await _file.setPosition(4);
    await _file.writeFrom(WavHeader.sizeField(length - 8));
    await _file.close();
  }
}
