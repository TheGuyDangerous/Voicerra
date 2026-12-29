import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/welcome/page_dots.dart';
import 'package:voicerra/widgets/welcome/welcome_columns.dart';

class WelcomeDock extends StatelessWidget {
  final int index;
  final int count;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  const WelcomeDock({
    super.key,
    required this.index,
    required this.count,
    required this.onSkip,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final layout = WindowLayout.of(context);
    final edge = LookScope.of(context).look.pageEdge;
    final space = MediaQuery.sizeOf(context).width;
    final side = layout == WindowLayout.phone
        ? edge
        : max(24.0, (space - WelcomeColumns.widthOf(context)) / 2);
    final below = layout == WindowLayout.phone ? 16.0 : 40.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(side, 8, side, below),
        child: Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                heightFactor: 1,
                child: TextButton(
                  onPressed: onSkip,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    minimumSize: const Size(64, 48),
                  ),
                  child: const Text('Skip'),
                ),
              ),
            ),
            PageDots(index: index, count: count),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                heightFactor: 1,
                child: FilledButton(
                  onPressed: onNext,
                  child: Text(index == count - 1 ? 'Start' : 'Next'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
