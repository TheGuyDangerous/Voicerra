import 'dart:math';

import 'package:material_ui/material_ui.dart';

class FreeSpace extends StatelessWidget {
  final double below;
  final Widget child;

  const FreeSpace({super.key, required this.below, required this.child});

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, space) {
        final used = space.precedingScrollExtent + below;
        return SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: max(space.viewportMainAxisExtent - used, 0),
            ),
            child: IntrinsicHeight(child: child),
          ),
        );
      },
    );
  }
}
