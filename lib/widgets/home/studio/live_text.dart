import 'package:material_ui/material_ui.dart';

class LiveText extends StatelessWidget {
  final String settled;
  final String? fresh;

  const LiveText({super.key, this.settled = '', this.fresh});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: SelectionArea(
        child: Text.rich(
          TextSpan(
            text: settled,
            children: [
              if (fresh != null) ...[
                TextSpan(
                  text: fresh,
                  style: TextStyle(color: color),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Container(
                    width: 3,
                    height: 24,
                    margin: const EdgeInsets.only(left: 4),
                    color: color,
                  ),
                ),
              ],
            ],
          ),
          style: theme.textTheme.titleLarge?.copyWith(height: 1.45),
        ),
      ),
    );
  }
}
