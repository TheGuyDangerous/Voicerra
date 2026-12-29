import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/search_field.dart';
import 'package:voicerra/widgets/recorder/running_recording.dart';

import '../helpers/app_driver.dart';
import '../helpers/recorder_tab.dart';
import '../helpers/split_driver.dart';

void main() {
  const hint = 'Choose a recording to open it here.';

  for (final look in Look.values) {
    testWidgets('${look.label} opens a recording beside the list', (
      tester,
    ) async {
      final tab = RecorderTab();
      await tab.open(tester, size: sideways, look: look);
      expect(find.text(hint), findsOneWidget);

      await tester.tap(find.text('Whales'));
      await pumpFiles(tester);
      expect(find.text('Whales'), findsNWidgets(2));
      expect(find.text('Song'), findsOneWidget);
      expect(find.text(hint), findsNothing);

      await tester.tap(find.text('Song'));
      await pumpFiles(tester);
      expect(find.byType(RecordingScreen), findsOneWidget);
      expect(find.text('Song'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });

    testWidgets('${look.label} keeps recording through every turn', (
      tester,
    ) async {
      final tab = RecorderTab();
      await tab.open(tester, size: sideways, look: look);
      await tester.tap(find.text('Whales'));
      await pumpFiles(tester);
      await tab.record(tester);
      expect(find.byType(RecordingScreen), findsNothing);
      expect(find.text('Song'), findsOneWidget);
      await tester.tap(find.text('Mark'));
      await tester.pump();

      final running = tester.element(find.byType(RunningRecording));
      for (final size in [upright, phone, sideways, phone]) {
        await resize(tester, size);
        expect(tester.takeException(), isNull);
        expect(tester.element(find.byType(RunningRecording)), running);
        expect(find.text('Mark 1'), findsOneWidget);
        final search = find.byType(SearchField).evaluate();
        expect(search.isNotEmpty, size == sideways);
      }
      expect(tab.recorder.calls, isNot(contains('stop')));
      expect(tab.recorder.calls, isNot(contains('pause')));
    });
  }

  for (final look in Look.values) {
    testWidgets('${look.label} still shows the recording it runs', (
      tester,
    ) async {
      final tab = RecorderTab();
      await tab.open(tester, size: sideways, look: look);
      await tab.record(tester);
      await tester.tap(find.text('Whales'));
      await pumpFiles(tester);
      expect(find.byType(RunningRecording), findsNothing);
      expect(find.byTooltip('Start recording'), findsNothing);

      await tester.tap(find.textContaining(RegExp('^Recording')));
      await tester.pumpAndSettle();
      expect(find.byType(RunningRecording), findsOneWidget);
      expect(tab.recorder.calls.where((call) => call == 'start'), [anything]);
    });
  }

  testWidgets('deleting the open recording closes it', (tester) async {
    final tab = RecorderTab();
    await tab.open(tester, size: sideways, look: Look.studio);
    await tester.tap(find.text('Whales'));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(find.byType(RecordingScreen), findsNothing);
    expect(find.text('Whales'), findsNothing);
    expect(find.text(hint), findsOneWidget);
  });
}
