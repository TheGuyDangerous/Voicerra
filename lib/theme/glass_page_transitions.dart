import 'package:material_ui/material_ui.dart';

import 'package:voicerra/theme/split_page_transitions.dart';
import 'package:voicerra/widgets/common/glass/glass_backstop.dart';

class GlassPageTransitions extends SplitPageTransitions {
  const GlassPageTransitions();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => super.buildTransitions(
    route,
    context,
    animation,
    secondaryAnimation,
    GlassBackstop(child: child),
  );
}
