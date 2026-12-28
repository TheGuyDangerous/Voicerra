import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/header_button.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

bool _canBeTapped(Widget widget) => widget is InkWell && widget.onTap != null;

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} has one record button', (tester) async {
      final recorder = FakeRecorder();
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await pumpFiles(tester);
      expect(find.byType(HeaderButton), findsOneWidget);
      expect(find.byWidgetPredicate(_canBeTapped), findsOneWidget);

      RecordingsDriver.record(recorder.folder, 'Whales');
      await tester.runAsync(texts.library.load);
      await pumpFiles(tester);
      expect(find.text('Whales'), findsOneWidget);
      expect(find.byTooltip('Start recording'), findsOneWidget);
      expect(find.text('Tap here to record'), findsNothing);
    });

    testWidgets('${look.label} has one way to save', (tester) async {
      FakeRecorder();
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await tester.tap(find.byTooltip('Start recording'));
      await pumpFiles(tester);

      expect(find.byTooltip('Stop and save'), findsOneWidget);
      expect(find.text('Save'), findsNothing);
      for (final word in ['Discard', 'Pause', 'Mark']) {
        expect(find.text(word), findsOneWidget);
      }
      await tester.tap(find.text('Discard'));
      await pumpFiles(tester);
    });
  }
}
