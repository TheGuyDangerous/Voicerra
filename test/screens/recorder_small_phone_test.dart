import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} shows recordings on a small phone', (
      tester,
    ) async {
      final recorder = FakeRecorder();
      RecordingsDriver.record(recorder.folder, 'A long talk about whales');
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpScreen(
        tester,
        RecorderScreen(texts: RecordingsDriver().texts),
        size: const Size(360, 640),
        look: look,
      );
      await pumpFiles(tester);

      expect(tester.takeException(), isNull);
      expect(find.textContaining('No text yet'), findsOneWidget);
    });
  }
}
