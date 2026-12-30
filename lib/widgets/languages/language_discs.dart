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

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final code in codes.take(_most))
          Align(
            alignment: Alignment.centerLeft,
            widthFactor: code == codes.take(_most).last ? 1 : 0.85,
            child: LanguageDisc(language: languageOf(code)),
          ),
      ],
    );
  }
}
