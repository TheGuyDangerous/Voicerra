import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/widgets/common/bar_indicator.dart';
import 'package:voicerra/widgets/common/panel_page.dart';

class AppSheet extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const AppSheet({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
  });

  static bool isPanel(BuildContext context) =>
      ModalRoute.of(context) is PageRoute;

  @override
  Widget build(BuildContext context) {
    if (isPanel(context)) {
      return PanelPage(title: title, subtitle: subtitle, children: children);
    }
    final theme = Theme.of(context);
    final look = LookScope.of(context).look;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final edge = EdgeInsets.symmetric(horizontal: look.pageEdge);

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: BarIndicator()),
          Padding(
            padding: edge,
            child: Text(title, style: theme.textTheme.headlineLarge),
          ),
          if (subtitle != null)
            Padding(
              padding: edge.copyWith(top: 4),
              child: Text(
                subtitle!,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: edge.copyWith(top: 16, bottom: 16 + bottomInset),
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
