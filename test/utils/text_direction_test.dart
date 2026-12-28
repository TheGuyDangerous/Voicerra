import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/text_direction.dart';

void main() {
  test('finds texts that are read from the right', () {
    expect(directionOf('سنتحدث اليوم عن الزخم.'), TextDirection.rtl);
    expect(directionOf('आज हम बात करेंगे।'), TextDirection.ltr);
    expect(directionOf('Good morning.'), TextDirection.ltr);
  });
}
