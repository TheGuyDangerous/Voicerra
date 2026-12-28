import 'package:material_ui/material_ui.dart';

class PlayerButton extends StatelessWidget {
  final String tooltip;
  final Alignment alignment;
  final VoidCallback onTap;
  final Widget child;

  const PlayerButton({
    super.key,
    required this.tooltip,
    required this.onTap,
    required this.child,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Tooltip(
        message: tooltip,
        child: InkResponse(
          onTap: onTap,
          child: SizedBox(
            height: 56,
            child: Align(alignment: alignment, child: child),
          ),
        ),
      ),
    );
  }
}
