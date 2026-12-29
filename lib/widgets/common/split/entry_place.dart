import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

class EntryPlace extends StatelessWidget {
  final Widget child;

  const EntryPlace({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    final listWidth = isWide ? WindowLayout.listWidthOf(context) : 0.0;

    return Padding(
      padding: EdgeInsets.only(left: listWidth),
      child: Stack(
        fit: StackFit.expand,
        children: [
          MediaQuery.removePadding(
            context: context,
            removeLeft: isWide,
            child: child,
          ),
          if (isWide)
            const Align(
              alignment: Alignment.centerLeft,
              child: VerticalDivider(),
            ),
        ],
      ),
    );
  }
}
