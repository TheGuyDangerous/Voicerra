import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

class ListPlace extends StatelessWidget {
  final Widget child;

  const ListPlace({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;

    return Align(
      alignment: Alignment.centerLeft,
      child: SizedBox(
        width: isWide ? WindowLayout.listWidthOf(context) : double.infinity,
        child: MediaQuery.removePadding(
          context: context,
          removeRight: isWide,
          child: child,
        ),
      ),
    );
  }
}
