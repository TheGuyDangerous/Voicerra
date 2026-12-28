import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/welcome/page_dots.dart';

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
    final edge = LookScope.of(context).look.pageEdge;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(edge, 8, edge, 16),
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
