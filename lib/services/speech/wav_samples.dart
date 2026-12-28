import 'dart:typed_data';

import 'package:voicerra/models/wav_header.dart';

Float32List monoSamples(Uint8List audio, WavHeader header) {
  final read = _reader(header);
  final data = ByteData.sublistView(audio);
  final width = header.bitsPerSample ~/ 8;
  final samples = Float32List(audio.length ~/ header.frameSize);
  for (int frame = 0; frame < samples.length; frame++) {
    double sum = 0;
    for (int channel = 0; channel < header.channels; channel++) {
      sum += read(data, frame * header.frameSize + channel * width);
    }
    samples[frame] = sum / header.channels;
  }
  return samples;
}

double Function(ByteData data, int at) _reader(WavHeader header) {
  if (header.frameSize != header.channels * header.bitsPerSample ~/ 8) {
    throw WavHeader.notWav;
  }
  if (header.isFloat && header.bitsPerSample == 32) {
    return (data, at) => data.getFloat32(at, Endian.little);
  }
  if (header.isPcm && header.bitsPerSample == 8) {
    return (data, at) => (data.getUint8(at) - 128) / 128;
  }
  if (header.isPcm && header.bitsPerSample == 16) {
    return (data, at) => data.getInt16(at, Endian.little) / 32768;
  }
  if (header.isPcm && header.bitsPerSample == 24) {
    return (data, at) =>
        (data.getInt16(at + 1, Endian.little) * 256 + data.getUint8(at)) /
        8388608;
  }
  if (header.isPcm && header.bitsPerSample == 32) {
    return (data, at) => data.getInt32(at, Endian.little) / 2147483648;
  }
  throw WavHeader.notWav;
}
