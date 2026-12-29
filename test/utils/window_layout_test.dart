import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

void main() {
  const windows = {
    'a phone': (Size(412, 915), WindowLayout.phone),
    'a phone held sideways': (Size(932, 430), WindowLayout.phone),
    'half of an iPad': (Size(594, 834), WindowLayout.phone),
    'an open foldable': (Size(673, 841), WindowLayout.medium),
    'an iPad 11 upright': (Size(834, 1210), WindowLayout.medium),
    'an iPad 11 sideways': (Size(1210, 834), WindowLayout.wide),
    'an iPad 13 upright': (Size(1032, 1376), WindowLayout.wide),
    'an Android tablet': (Size(1280, 800), WindowLayout.wide),
  };

  for (final MapEntry(key: name, value: (size, layout)) in windows.entries) {
    test('$name is ${layout.name}', () {
      expect(WindowLayout.ofSize(size), layout);
    });
  }
}
