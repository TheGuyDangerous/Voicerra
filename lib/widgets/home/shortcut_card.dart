import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/app_colors.dart';

class ShortcutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget page;

  const ShortcutCard({
    super.key,
    required this.icon,
    required this.title,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: () =>
            Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => page)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: brandMint,
            borderRadius: BorderRadius.circular(20),
            boxShadow: kElevationToShadow[1],
          ),
          child: Row(
            spacing: 10,
            children: [
              Icon(icon, color: brandGreen, size: 20),
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(color: brandGreen),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
