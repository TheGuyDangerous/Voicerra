import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  testWidgets('keeps only the chosen part', (tester) async {
    final page = RecordingPage();
    await page.open(tester);
    await tester.tap(find.byTooltip('Trim'));
    await tester.pumpAndSettle();
    final keep = find.widgetWithText(FilledButton, 'Keep this part');
    expect(tester.widget<FilledButton>(keep).onPressed, isNull);

    final slider = tester.widget<RangeSlider>(find.byType(RangeSlider));
    slider.onChanged!(const RangeValues(0.5, 1));
    await tester.pump();
    expect(find.text('0:05 to 0:10, 0:05 stays'), findsOneWidget);
    await tester.tap(keep);
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    final recording = page.recordings.library.recordings.single;
    expect(recording.length, const Duration(seconds: 5));
    expect(find.text('Hello there.'), findsNothing);
    expect(find.text('Whales sing.'), findsOneWidget);
    expect(find.text('0:05'), findsOneWidget);
  });
}
