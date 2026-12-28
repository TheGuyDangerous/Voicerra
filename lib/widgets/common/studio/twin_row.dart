import 'package:material_ui/material_ui.dart';

class TwinRow extends StatelessWidget {
  final Widget left;
  final Widget right;

  const TwinRow({super.key, required this.left, required this.right});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          Expanded(child: right),
        ],
      ),
    );
  }
}
