import 'dart:typed_data';

class ProtoField {
  final int number;
  final Object value;

  const ProtoField(this.number, this.value);
}

Iterable<ProtoField> protoFields(Uint8List bytes) sync* {
  int position = 0;

  int readNumber() {
    int number = 0;
    for (int shift = 0; ; shift += 7) {
      final byte = bytes[position++];
      number |= (byte & 0x7F) << shift;
      if (byte < 0x80) return number;
    }
  }

  Uint8List readBytes(int length) {
    position += length;
    return Uint8List.sublistView(bytes, position - length, position);
  }

  while (position < bytes.length) {
    final key = readNumber();
    final value = switch (key & 7) {
      0 => readNumber(),
      1 => readBytes(8),
      2 => readBytes(readNumber()),
      5 => readBytes(4),
      _ => throw const FormatException('unknown field'),
    };
    yield ProtoField(key >> 3, value);
  }
}
