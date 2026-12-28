import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recordings.dart';

void main() {
  testWidgets('says that the microphone is denied', (tester) async {
    mockChannel('flutter.baseflow.com/permissions/methods', (_) => {7: 0});
    await pumpScreen(tester, RecorderScreen(texts: RecordingsDriver().texts));

    await tester.tap(find.byTooltip('Start recording'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Voicerra cannot hear you'), findsOneWidget);
    expect(find.text('Pause'), findsNothing);
  });

  testWidgets('keeps its size while the keyboard is open', (tester) async {
    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    await pumpScreen(
      tester,
      RecorderScreen(texts: RecordingsDriver().texts),
      size: const Size(375, 667),
    );

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(Scaffold)).height, 667);
    expect(find.byTooltip('Start recording').hitTestable(), findsOneWidget);
  });

  testWidgets('the record button can be reached in landscape', (tester) async {
    const spaceAboveTheTabs = Size(667, 285);
    await pumpScreen(
      tester,
      RecorderScreen(texts: RecordingsDriver().texts),
      size: spaceAboveTheTabs,
    );
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.byTooltip('Start recording'));
    await tester.pump();
    expect(find.byTooltip('Start recording').hitTestable(), findsOneWidget);
  });
}
