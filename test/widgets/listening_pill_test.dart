import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/main/listening_pill.dart';
import 'package:voicerra/widgets/main/listening_strip.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('listening shows beside another tab and can be stopped', (
    tester,
  ) async {
    int taps = 0;
    final home = HomeDriver();
    final screen = home.screen;
    Widget tabs(int index) => Scaffold(
      body: Row(
        children: [
          ListeningStrip(
            controller: home.controller,
            child: ListeningPill(
              controller: home.controller,
              onTap: () => taps++,
            ),
          ),
          Expanded(
            child: IndexedStack(
              index: index,
              children: [screen, const SizedBox.expand()],
            ),
          ),
        ],
      ),
    );
    await pumpScreen(tester, tabs(0), size: const Size(1210, 834));
    await home.tapMic(tester);
    expect(find.byType(ListeningPill), findsNothing);

    await pumpScreen(tester, tabs(1), size: const Size(1210, 834));
    await tester.pumpAndSettle();
    expect(find.text('0:00'), findsOneWidget);
    await tester.tap(find.text('0:00'));
    expect(taps, 1);

    await tester.tap(find.byTooltip('Stop listening'));
    home.engine.end();
    await tester.pumpAndSettle();
    expect(home.microphone.isOpen, isFalse);
    expect(find.byType(ListeningPill), findsNothing);
  });
}
