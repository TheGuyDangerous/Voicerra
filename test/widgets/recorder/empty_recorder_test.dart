import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/recorder/empty/hint_arrow_painter.dart';

import '../../helpers/app_driver.dart';
import '../../helpers/fake_recorder.dart';
import '../../helpers/fake_recordings.dart';
import '../../helpers/split_driver.dart';

bool _isArrow(Widget widget) =>
    widget is CustomPaint && widget.painter is HintArrowPainter;

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} fills every window and points at the button', (
      tester,
    ) async {
      FakeRecorder();
      final texts = RecordingsDriver().texts;
      await pumpScreen(tester, RecorderScreen(texts: texts), look: look);
      await pumpFiles(tester);

      for (final size in [phone, upright, sideways, const Size(1280, 800)]) {
        tester.view.physicalSize = size;
        await tester.pump();
        final button = tester.getRect(find.byType(HeaderButton));
        final arrow = tester.getRect(find.byWidgetPredicate(_isArrow));
        expect(arrow.right - 33, closeTo(button.center.dx, 4));
        expect(arrow.top, greaterThan(button.bottom));

        final list = tester.state<ScrollableState>(find.byType(Scrollable));
        expect(list.position.maxScrollExtent, 0);
        expect(find.byTooltip('Start recording'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  }
}
