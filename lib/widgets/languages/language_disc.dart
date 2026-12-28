import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/studio/icon_disc.dart';

class LanguageDisc extends StatelessWidget {
  final SpokenLanguage language;
  final bool isBright;

  const LanguageDisc({
    super.key,
    required this.language,
    this.isBright = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    if (language.code.isEmpty) {
      return IconDisc(icon: Iconsax.global_copy, isBright: isBright);
    }

    return ExcludeSemantics(
      child: CircleAvatar(
        radius: 20,
        backgroundColor: isBright
            ? colors.onPrimaryContainer
            : colors.primaryContainer,
        child: Text(
          language.shortCode,
          textScaler: TextScaler.noScaling,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: 19,
            height: 1.1,
            color: isBright
                ? colors.primaryContainer
                : colors.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
