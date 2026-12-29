import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';

class LabelChoice extends StatelessWidget {
  final String label;
  final String name;
  final VoidCallback? onTap;

  const LabelChoice({
    super.key,
    required this.label,
    required this.name,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: LabelLine(label: label, name: name),
      ),
    );
  }
}
