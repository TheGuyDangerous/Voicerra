import 'package:material_ui/material_ui.dart';

class ReadText extends StatelessWidget {
  final String text;
  final int letters;
  final TextStyle? style;
  final Color restColor;

  const ReadText({
    super.key,
    required this.text,
    required this.letters,
    required this.style,
    required this.restColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: text.substring(0, letters),
        children: [
          TextSpan(
            text: text.substring(letters),
            style: TextStyle(color: restColor),
          ),
        ],
      ),
      style: style,
    );
  }
}
