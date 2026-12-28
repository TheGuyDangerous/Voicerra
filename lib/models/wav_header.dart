import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

class WavHeader {
  static const FormatException notWav = FormatException('not a WAV file');

  final Uint8List format;
  final int audioStart;
  final int audioLength;

  const WavHeader({
    required this.format,
    required this.audioStart,
    required this.audioLength,
  });

  bool get isPcm => _kind == 1;
  bool get isFloat => _kind == 3;
  int get channels => _short(2);
  int get sampleRate =>
      ByteData.sublistView(format).getUint32(4, Endian.little);
  int get bitsPerSample => _short(14);
  int get byteRate => ByteData.sublistView(format).getUint32(8, Endian.little);
  int get frameSize => _short(12);

  int get _kind =>
      _short(0) == 0xFFFE && format.length >= 26 ? _short(24) : _short(0);

  int _short(int at) =>
      ByteData.sublistView(format).getUint16(at, Endian.little);

  static Future<WavHeader> read(RandomAccessFile file) async {
    final fileLength = await file.length();
    await file.setPosition(0);
    final start = String.fromCharCodes(await file.read(12));
    if (!start.startsWith('RIFF') || !start.endsWith('WAVE')) throw notWav;

    Uint8List? format;
    int position = 12;
    while (position + 8 <= fileLength) {
      await file.setPosition(position);
      final chunk = await file.read(8);
      final name = String.fromCharCodes(chunk, 0, 4);
      final size = ByteData.sublistView(chunk).getUint32(4, Endian.little);
      position += 8;
      if (name == 'fmt ') format = await file.read(min(size, 40));
      if (name == 'data') {
        if (format == null || format.length < 16) throw notWav;
        final rest = fileLength - position;
        return WavHeader(
          format: format,
          audioStart: position,
          audioLength: size == 0 ? rest : min(size, rest),
        );
      }
      position += size + size % 2;
    }
    throw notWav;
  }

  static Uint8List pcmFormat(int sampleRate) {
    final format = ByteData(16)
      ..setUint16(0, 1, Endian.little)
      ..setUint16(2, 1, Endian.little)
      ..setUint32(4, sampleRate, Endian.little)
      ..setUint32(8, sampleRate * 2, Endian.little)
      ..setUint16(12, 2, Endian.little)
      ..setUint16(14, 16, Endian.little);
    return format.buffer.asUint8List();
  }

  static Uint8List build(Uint8List format, int audioLength) {
    final bytes = BytesBuilder()
      ..add('RIFF'.codeUnits)
      ..add(sizeField(20 + format.length + audioLength))
      ..add('WAVEfmt '.codeUnits)
      ..add(sizeField(format.length))
      ..add(format)
      ..add('data'.codeUnits)
      ..add(sizeField(audioLength));
    return bytes.takeBytes();
  }

  static Uint8List sizeField(int bytes) {
    final field = ByteData(4)
      ..setUint32(0, min(bytes, 0xFFFFFFFF), Endian.little);
    return field.buffer.asUint8List();
  }
}
