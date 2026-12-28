import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/file_parts.dart';

void main() {
  late FileParts parts;

  setUp(() {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    parts = FileParts('${folder.path}/a.onnx', bytes: 10, partBytes: 4);
  });

  void write(int index, List<int> bytes) => parts.file(index)
    ..createSync(recursive: true)
    ..writeAsBytesSync(bytes);

  test('joins the parts in order, a short one counts as missing', () async {
    write(0, [1, 2, 3, 4]);
    write(1, [5, 6]);
    write(2, [9, 10]);
    expect(parts.missing(), [1]);
    expect(parts.receivedBytes, 6);

    write(1, [5, 6, 7, 8]);
    await parts.join();

    expect(parts.joined.readAsBytesSync(), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    expect(parts.folder.existsSync(), isFalse);
  });

  test('goes on where joining was interrupted', () async {
    parts.joined.writeAsBytesSync([1, 2, 3, 4, 5, 6]);
    write(1, [5, 6, 7, 8]);
    write(2, [9, 10]);
    expect(parts.isComplete, isTrue);

    await parts.join();

    expect(parts.joined.readAsBytesSync(), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  });
}
