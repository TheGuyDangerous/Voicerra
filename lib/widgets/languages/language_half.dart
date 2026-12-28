import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class LanguageHalf extends StatelessWidget {
  final String label;
  final String? name;
  final SpokenLanguage language;
  final bool isBright;
  final VoidCallback? onTap;

  const LanguageHalf({
    super.key,
    required this.label,
    required this.language,
    this.name,
    this.isBright = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          spacing: 10,
          children: [
            LanguageDisc(language: language, isBright: isBright),
            Expanded(
              child: LabelLine(label: label, name: name ?? language.name),
            ),
          ],
        ),
      ),
    );
  }
}
