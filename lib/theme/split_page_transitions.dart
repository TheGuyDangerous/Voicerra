import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class SplitPageTransitions extends PageTransitionsTheme {
  const SplitPageTransitions();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final isWide = WindowLayout.of(context) == WindowLayout.wide;
    if (isWide && route is EntryRoute) return child;
    return super.buildTransitions(
      route,
      context,
      animation,
      isWide && route is ListRoute
          ? kAlwaysDismissedAnimation
          : secondaryAnimation,
      child,
    );
  }
}
