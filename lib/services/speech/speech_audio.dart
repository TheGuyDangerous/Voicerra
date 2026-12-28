import 'dart:typed_data';

const int speechRate = 16000;

Duration speechTime(int samples) =>
    Duration(microseconds: samples * 1000000 ~/ speechRate);

Float32List samplesOf(Uint8List pcm) {
  final data = ByteData.sublistView(pcm);
  final samples = Float32List(pcm.length ~/ 2);
  for (int i = 0; i < samples.length; i++) {
    samples[i] = data.getInt16(i * 2, Endian.little) / 32768;
  }
  return samples;
}
