import 'package:material_ui/material_ui.dart';

class NoteStar extends StatelessWidget {
  final Color color;

  const NoteStar({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.star_rounded,
      size: 22,
      color: color,
      semanticLabel: 'Important',
    );
  }
}
