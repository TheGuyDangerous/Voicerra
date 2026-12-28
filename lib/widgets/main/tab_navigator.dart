import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class TabNavigator extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final bool isSelected;
  final AppTab tab;

  const TabNavigator({
    super.key,
    required this.navigatorKey,
    required this.isSelected,
    required this.tab,
  });

  Route<void> _firstRoute(RouteSettings settings) {
    if (tab.isList) {
      return ListRoute(settings: settings, builder: (_) => tab.page);
    }
    return MaterialPageRoute(settings: settings, builder: (_) => tab.page);
  }

  @override
  Widget build(BuildContext context) {
    return NavigatorPopHandler<void>(
      enabled: isSelected,
      onPopWithResult: (_) => navigatorKey.currentState?.maybePop(),
      child: Navigator(key: navigatorKey, onGenerateRoute: _firstRoute),
    );
  }
}
