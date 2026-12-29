import 'package:flutter/widgets.dart';

import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/glass/native_part.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

class GlassBackstop extends StatelessWidget {
  final Widget child;

  const GlassBackstop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route is EntryRoute && route.isBeside) return child;
    if (!LiquidGlass.isAvailable || route == null) return child;

    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: ListenableBuilder(
            listenable: route.animation!,
            builder: (context, part) => Offstage(
              offstage: route.opaque && route.animation!.isCompleted,
              child: part,
            ),
            child: const NativePart(type: 'backstop'),
          ),
        ),
        child,
      ],
    );
  }
}
