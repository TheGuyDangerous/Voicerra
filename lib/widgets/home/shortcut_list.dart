import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/nonstop/nonstop_screen.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/widgets/home/shortcut_card.dart';

class ShortcutList extends StatelessWidget {
  const ShortcutList({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        spacing: 15,
        children: [
          ShortcutCard(
            title: 'Nonstop Mode',
            icon: Iconsax.microphone_copy,
            page: NonstopScreen(),
          ),
          ShortcutCard(
            title: 'Translate',
            icon: Icons.translate,
            page: TranslateScreen(),
          ),
          ShortcutCard(
            title: 'Settings',
            icon: Icons.person_outline_sharp,
            page: SettingsScreen(),
          ),
        ],
      ),
    );
  }
}
