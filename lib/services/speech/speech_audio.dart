import 'dart:typed_data';

const int speechRate = 16000;

Duration speechTime(int samples) =>
    Duration(microseconds: samples * 1000000 ~/ speechRate);

Uint8List pcmOf(Float32List samples) {
  final pcm = ByteData(samples.length * 2);
  for (int i = 0; i < samples.length; i++) {
    final value = (samples[i] * 32767).round().clamp(-32768, 32767);
    pcm.setInt16(i * 2, value, Endian.little);
  }
  return pcm.buffer.asUint8List();
}

Float32List samplesOf(Uint8List pcm) {
  final data = ByteData.sublistView(pcm);
  final samples = Float32List(pcm.length ~/ 2);
  for (int i = 0; i < samples.length; i++) {
    samples[i] = data.getInt16(i * 2, Endian.little) / 32768;
  }
  return samples;
}
