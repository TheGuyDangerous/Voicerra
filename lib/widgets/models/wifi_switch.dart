import 'package:material_ui/material_ui.dart';

class WifiSwitch extends StatelessWidget {
  final bool value;
  final String subtitle;
  final ValueChanged<bool> onChanged;

  const WifiSwitch({
    super.key,
    required this.value,
    required this.subtitle,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text('Only on Wi-Fi', style: theme.textTheme.titleMedium),
      subtitle: Text(subtitle, style: theme.textTheme.bodyMedium),
      value: value,
      onChanged: onChanged,
    );
  }
}
