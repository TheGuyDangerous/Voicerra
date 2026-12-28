import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/main/listening_line.dart';
import 'package:voicerra/widgets/main/listening_strip.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  late HomeDriver home;
  late Widget screen;
  int taps = 0;

  Widget tabs(int index) => Scaffold(
    bottomNavigationBar: ListeningStrip(
      controller: home.controller,
      child: ListeningLine(controller: home.controller, onTap: () => taps++),
    ),
    body: IndexedStack(
      index: index,
      children: [screen, const SizedBox.expand()],
    ),
  );

  for (final look in Look.values) {
    testWidgets('${look.label} goes on in another tab and says so', (
      tester,
    ) async {
      home = HomeDriver();
      screen = home.screen;
      await pumpScreen(tester, tabs(0), look: look);
      await home.tapMic(tester);
      expect(find.text('Still listening'), findsNothing);

      await pumpScreen(tester, tabs(1), look: look);
      await tester.pumpAndSettle();
      expect(home.microphone.isOpen, isTrue);
      home.microphone.send(Uint8List(64000));
      home.engine.finishPiece('One.');
      await tester.pumpAndSettle();
      expect(find.text('0:02'), findsOneWidget);
      await tester.tap(find.text('Still listening'));
      expect(taps, greaterThan(0));

      await tester.tap(find.byTooltip('Stop listening'));
      home.engine.end();
      await tester.pumpAndSettle();
      expect(home.microphone.isOpen, isFalse);
      expect(find.text('Still listening'), findsNothing);

      await pumpScreen(tester, tabs(0), look: look);
      await tester.pumpAndSettle();
      expect(find.textContaining('One.'), findsOneWidget);
    });
  }
}
