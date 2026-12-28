import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

class FullPageEntry extends StatelessWidget {
  final VoidCallback onWider;
  final Widget child;

  const FullPageEntry({super.key, required this.onWider, required this.child});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);

    if (WindowLayout.of(context) != WindowLayout.phone) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (route == null || !route.isActive) return;
        route.navigator!.removeRoute(route);
        onWider();
      });
    }
    return child;
  }
}
