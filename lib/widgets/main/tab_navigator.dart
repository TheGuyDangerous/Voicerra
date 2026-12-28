import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/notes/lock/notes_gate.dart';

class TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final bool isSelected;
  final Widget page;
  final bool isLockable;

  const TabNavigator({
    super.key,
    required this.navigatorKey,
    required this.isSelected,
    required this.page,
    this.isLockable = false,
  });

  @override
  Widget build(BuildContext context) {
    final pages = Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) =>
          MaterialPageRoute<void>(settings: settings, builder: (_) => page),
    );

    return NavigatorPopHandler<void>(
      enabled: isSelected,
      onPopWithResult: (_) => navigatorKey.currentState?.maybePop(),
      child: isLockable ? NotesGate(child: pages) : pages,
    );
  }
}
