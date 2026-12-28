import 'dart:io';
import 'dart:typed_data';

import 'package:voicerra/models/audio_tag.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/services/voice/wav_writer.dart';
import 'package:voicerra/utils/voice/loudness.dart';

class SoundWriter {
  static const Duration _pause = Duration(milliseconds: 250);

  final String path;
  WavWriter? _file;
  int _rate = 1;
  int _samples = 0;
  bool isDone = false;

  SoundWriter(this.path);

  int get bytes => _samples * 2;
  Duration get length => Duration(milliseconds: _samples * 1000 ~/ _rate);

  Future<void> add(Sound sound) async {
    if (sound.samples.isEmpty) throw StateError('no sound');
    _rate = sound.rate;
    final file = _file ??= await WavWriter.open(path, _rate);
    final pause = Float32List(_rate * _pause.inMilliseconds ~/ 1000);
    await file.add(evenLoudness(sound.samples));
    await file.add(pause);
    _samples += sound.samples.length + pause.length;
  }

  Future<void> finish(List<AudioTag> tags) async {
    await _file?.close(tags: tags);
    isDone = true;
  }

  Future<void> discard() async {
    await _file?.close();
    final file = File(path);
    if (file.existsSync()) await file.delete();
  }
}
