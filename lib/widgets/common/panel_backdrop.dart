import 'package:material_ui/material_ui.dart';

class PanelBackdrop extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onTap;

  const PanelBackdrop({
    super.key,
    required this.isVisible,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: AnimatedOpacity(
        opacity: isVisible ? 1 : 0,
        duration: const Duration(milliseconds: 150),
        child: GestureDetector(
          onTap: onTap,
          child: const ColoredBox(
            color: Colors.black54,
            child: SizedBox.expand(),
          ),
        ),
      ),
    );
  }
}
