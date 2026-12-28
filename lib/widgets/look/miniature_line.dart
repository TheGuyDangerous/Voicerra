import 'package:material_ui/material_ui.dart';

class MiniatureLine extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const MiniatureLine({
    super.key,
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: width,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
