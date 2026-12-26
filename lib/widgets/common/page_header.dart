import 'package:material_ui/material_ui.dart';

class PageHeader extends StatelessWidget {
  final String title;
  final Widget trailing;

  const PageHeader({super.key, required this.title, required this.trailing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(25),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(title, style: theme.textTheme.headlineLarge),
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}
