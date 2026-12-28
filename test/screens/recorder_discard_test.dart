import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} marks, and asks before it discards', (
      tester,
    ) async {
      final recorder = FakeRecorder();
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await pumpFiles(tester);
      await tester.tap(find.byTooltip('Start recording'));
      await pumpFiles(tester);
      await tester.tap(find.text('Mark'));
      await tester.pump();
      expect(find.text('Mark 1'), findsOneWidget);

      await tester.tap(find.text('Discard'));
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text('No'));
      await pumpFiles(tester);
      expect(recorder.draft.existsSync(), isTrue);

      await tester.tap(find.text('Discard'));
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text('Yes'));
      await pumpFiles(tester);
      expect(recorder.draft.existsSync(), isFalse);
      expect(find.byTooltip('Start recording'), findsOneWidget);
    });
  }
}
