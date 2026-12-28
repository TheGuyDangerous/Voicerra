import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/wave.dart';

class SoundLine extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final String label;
  final List<double> levels;
  final double progress;
  final VoidCallback onTap;

  const SoundLine({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.label,
    required this.levels,
    required this.onTap,
    this.progress = 1,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      label: tooltip,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Look.calm.pageEdge),
          child: SizedBox(
            height: 72,
            child: Row(
              children: [
                Icon(icon, size: 28, color: theme.colorScheme.primary),
                const SizedBox(width: 16),
                Expanded(
                  child: Wave(levels: levels, progress: progress, step: 8),
                ),
                const SizedBox(width: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 170),
                  child: Text(label, style: theme.textTheme.titleSmall),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
