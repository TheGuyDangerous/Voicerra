import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/widgets/common/item_row.dart';
import 'package:voicerra/widgets/welcome/welcome_page.dart';

class UsesPage extends StatelessWidget {
  const UsesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomePage(
      title: 'Say it,\nread it',
      text:
          'Voicerra writes down what you say. '
          'Once it is set up, it works without internet.',
      children: [
        const ItemRow(
          icon: Iconsax.microphone_copy,
          title: 'Speak',
          subtitle: 'Your words become text, in 77 languages and Hinglish',
        ),
        const ItemRow(
          icon: Iconsax.record_circle_copy,
          title: 'Record',
          subtitle: 'Keep the sound and read it later',
        ),
        if (TranslationSupport.isAvailable)
          const ItemRow(
            icon: Iconsax.translate_copy,
            title: 'Translate',
            subtitle: 'Into 102 languages',
          ),
        const ItemRow(
          icon: Iconsax.sound_copy,
          title: 'Hear',
          subtitle: 'Any text, read aloud',
        ),
      ],
    );
  }
}
