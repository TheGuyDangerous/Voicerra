import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/back_arrow.dart';
import 'package:voicerra/widgets/common/split/entry_route.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final Widget trailing;

  const PageHeader({super.key, required this.title, required this.trailing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCalm = LookScope.of(context).look == Look.calm;
    final route = ModalRoute.of(context);
    final isBesideList =
        route is EntryRoute &&
        route.isFirstEntry &&
        WindowLayout.of(context) == WindowLayout.wide;
    final canGoBack = !isBesideList && (route?.canPop ?? false);
    final isGlass = LiquidGlass.isAvailable;
    final double arrowSpace = canGoBack && !isGlass ? 16 : 0;

    return Padding(
      padding: isCalm
          ? EdgeInsets.fromLTRB(28 - arrowSpace, 20, 28, 24)
          : EdgeInsets.fromLTRB(33 - arrowSpace, 25, 25, 25),
      child: Row(
        children: [
          if (canGoBack) const BackArrow(),
          if (canGoBack && isGlass) const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineLarge,
            ),
          ),
          const SizedBox(width: 16),
          trailing,
        ],
      ),
    );
  }
}
