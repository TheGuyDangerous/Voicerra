import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

class FullPageEntry extends StatelessWidget {
  final VoidCallback onWider;
  final Widget child;

  const FullPageEntry({super.key, required this.onWider, required this.child});

  void _move(ModalRoute<Object?> route) {
    if (!route.isCurrent) return;
    route.navigator!.removeRoute(route);
    onWider();
  }

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)!;
    final isPhone = WindowLayout.of(context) == WindowLayout.phone;
    final above = route.secondaryAnimation!;

    return ListenableBuilder(
      listenable: above,
      builder: (context, child) {
        if (!isPhone && route.isCurrent && above.isDismissed) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _move(route));
        }
        return child!;
      },
      child: child,
    );
  }
}
