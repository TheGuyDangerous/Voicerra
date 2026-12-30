import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/widgets/languages/language_disc.dart';

class LanguageDiscs extends StatelessWidget {
  static const int _most = 3;

  final List<String> codes;

  const LanguageDiscs({super.key, required this.codes});

  @override
  Widget build(BuildContext context) {
    if (codes.length < 2) {
      return LanguageDisc(language: languageOf(codes.firstOrNull ?? ''));
    }

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        spacing: 4,
        children: [
          for (final code in codes.take(_most))
            LanguageDisc(language: languageOf(code)),
        ],
      ),
    );
  }
}
