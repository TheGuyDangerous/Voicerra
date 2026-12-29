import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/entry_place.dart';
import 'package:voicerra/widgets/common/split/list_place.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class SplitPage extends StatelessWidget {
  final Widget list;
  final Widget hint;
  final Widget? main;

  const SplitPage({
    super.key,
    required this.list,
    required this.hint,
    this.main,
  });

  @override
  Widget build(BuildContext context) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final chosen = ListRoute.of(context)?.chosen;

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ListPlace(
            child: Visibility(
              visible: isWide || main == null,
              maintainState: true,
              child: list,
            ),
          ),
          EntryPlace(
            child: ListenableBuilder(
              listenable: chosen ?? kAlwaysDismissedAnimation,
              builder: (context, child) => Visibility(
                visible: isWide ? chosen?.value == null : main != null,
                maintainState: true,
                child: child!,
              ),
              child: main ?? (isWide ? hint : const SizedBox.shrink()),
            ),
          ),
        ],
      ),
    );
  }
}
