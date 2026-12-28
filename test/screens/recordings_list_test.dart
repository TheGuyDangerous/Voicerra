import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} groups by day and finds names', (tester) async {
      final folder = FakeRecorder().folder;
      final yesterday = DateUtils.addDaysToDate(DateTime.now(), -1);
      RecordingsDriver.record(folder, 'Whales');
      RecordingsDriver.record(folder, 'Song').setLastModifiedSync(yesterday);
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await pumpFiles(tester);
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Yesterday'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'whal');
      await pumpFiles(tester);
      expect(find.text('Whales'), findsOneWidget);
      expect(find.text('Song'), findsNothing);

      await tester.enterText(find.byType(TextField), 'xyz');
      await pumpFiles(tester);
      expect(find.text('No recording has these words.'), findsOneWidget);
    });

    testWidgets('${look.label} has an empty page', (tester) async {
      FakeRecorder();
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await pumpFiles(tester);

      expect(find.text('Record a talk and get its text too.'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
    });
  }
}
