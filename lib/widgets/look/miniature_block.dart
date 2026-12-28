import 'package:material_ui/material_ui.dart';

class MiniatureBlock extends StatelessWidget {
  final Color color;
  final Color dot;

  const MiniatureBlock({super.key, required this.color, required this.dot});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
      ),
    );
  }
}
