import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class MyAppBar extends StatelessWidget {
  final String title;
  final VoidCallback onIconTap;
  final IconData iconName;

  const MyAppBar({
    super.key,
    required this.onIconTap,
    required this.title,
    required this.iconName,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                title,
                style: GoogleFonts.bebasNeue(
                  fontSize: 42,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: onIconTap,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0x28ffffff)),
                borderRadius: BorderRadius.circular(16),
                color: Theme.of(context).colorScheme.onSecondary,
              ),
              child: Icon(
                iconName,
                size: 36,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
