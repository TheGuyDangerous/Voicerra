import 'package:material_ui/material_ui.dart';

class TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final bool isSelected;
  final Widget page;

  const TabNavigator({
    super.key,
    required this.navigatorKey,
    required this.isSelected,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return NavigatorPopHandler<void>(
      enabled: isSelected,
      onPopWithResult: (_) => navigatorKey.currentState?.maybePop(),
      child: Navigator(
        key: navigatorKey,
        onGenerateRoute: (settings) =>
            MaterialPageRoute<void>(settings: settings, builder: (_) => page),
      ),
    );
  }
}
