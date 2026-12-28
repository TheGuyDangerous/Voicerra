import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/recorder/empty/recorder_motion.dart';

void main() {
  late Animation<double> motion;

  Future<void> pumpMotion(
    WidgetTester tester, {
    bool isStill = false,
    int tab = 0,
  }) {
    return tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: isStill),
        child: IndexedStack(
          textDirection: TextDirection.ltr,
          index: tab,
          children: [
            RecorderMotion(
              builder: (value) {
                motion = value;
                return const SizedBox();
              },
            ),
            const SizedBox(),
          ],
        ),
      ),
    );
  }

  testWidgets('stands still when animations are off', (tester) async {
    await pumpMotion(tester, isStill: true);
    expect(motion.isAnimating, isFalse);
    expect(tester.binding.hasScheduledFrame, isFalse);

    await pumpMotion(tester);
    expect(motion.isAnimating, isTrue);
  });

  testWidgets('stops on a hidden tab and starts again', (tester) async {
    await pumpMotion(tester);
    await pumpMotion(tester, tab: 1);
    await tester.pump();
    expect(motion.isAnimating, isFalse);
    expect(tester.binding.hasScheduledFrame, isFalse);

    await pumpMotion(tester);
    expect(motion.isAnimating, isTrue);
  });

  testWidgets('comes to rest by itself', (tester) async {
    await pumpMotion(tester);
    await tester.pumpAndSettle();
    expect(motion.isAnimating, isFalse);
  });
}
