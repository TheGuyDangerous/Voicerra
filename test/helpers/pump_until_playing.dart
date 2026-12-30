import 'package:flutter_test/flutter_test.dart';

import 'app_driver.dart';
import 'fake_pieces.dart';

Future<void> pumpUntilPlaying(WidgetTester tester, FakePieces pieces) async {
  for (int turn = 0; turn < 50 && !pieces.calls.contains('play'); turn++) {
    await tester.pump(const Duration(milliseconds: 100));
    await pumpFiles(tester);
  }
}
