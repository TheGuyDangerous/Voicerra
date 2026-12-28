import 'dart:typed_data';

class M4aBox {
  static const int _header = 8;

  final int start;
  final String name;
  final Uint8List bytes;

  const M4aBox(this.start, this.name, this.bytes);

  Uint8List get content => Uint8List.sublistView(bytes, _header);
}

List<M4aBox> boxesOf(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  final boxes = <M4aBox>[];
  int position = 0;
  while (position + 8 <= bytes.length) {
    int size = data.getUint32(position);
    if (size == 1) size = data.getUint64(position + 8);
    if (size == 0) size = bytes.length - position;
    if (size < 8 || position + size > bytes.length) {
      throw const FormatException('not an M4A file');
    }
    final name = String.fromCharCodes(bytes, position + 4, position + 8);
    final box = Uint8List.sublistView(bytes, position, position + size);
    boxes.add(M4aBox(position, name, box));
    position += size;
  }
  return boxes;
}

Uint8List makeBox(String name, List<int> content) {
  final box = Uint8List(content.length + 8);
  ByteData.sublistView(box).setUint32(0, box.length);
  box.setAll(4, name.codeUnits);
  box.setAll(8, content);
  return box;
}
