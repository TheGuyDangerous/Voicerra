import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';

import '../helpers/app_driver.dart';

void main() {
  Future<void> pumpPanel(WidgetTester tester) => pumpScreen(
    tester,
    const Scaffold(
      body: SlidingPanel(
        body: SizedBox.expand(),
        children: [TranscriptHeader(text: 'hello')],
      ),
    ),
  );

  testWidgets('the copy button works while the panel is closed', (
    tester,
  ) async {
    mockChannel('PonnamKarthik/fluttertoast', (_) => true);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method != 'Clipboard.setData') return null;
        copied = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        return null;
      },
    );
    await pumpPanel(tester);

    expect(find.text('Swipe Up for more'), findsOneWidget);
    await tester.tap(find.byTooltip('Copy text'));
    await tester.pump(const Duration(seconds: 2));

    expect(copied, 'hello');
  });

  testWidgets('the panel is dragged open and closed by a tap outside', (
    tester,
  ) async {
    await pumpPanel(tester);

    await tester.drag(find.text('Swipe Up for more'), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('Swipe down to close'), findsOneWidget);

    await tester.tapAt(const Offset(100, 50));
    await tester.pumpAndSettle();
    expect(find.text('Swipe Up for more'), findsOneWidget);
  });
}
