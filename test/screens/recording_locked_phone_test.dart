import 'package:flutter_test/flutter_test.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  testWidgets('a recording plays on when the phone is locked', (tester) async {
    final page = RecordingPage();
    await page.open(tester);
    await tester.tap(find.byTooltip('Play').first);
    await pumpFiles(tester);
    final before = page.player.pauses;

    sendToBackground(tester);
    await pumpFiles(tester);
    expect(page.player.pauses, before);
  });
}
