import 'package:material_ui/material_ui.dart';

class MessageTouch extends StatelessWidget {
  final bool hasAction;
  final VoidCallback onClose;
  final Widget child;

  const MessageTouch({
    super.key,
    required this.hasAction,
    required this.onClose,
    required this.child,
  });

  void _swipe(DragEndDetails details) {
    if ((details.primaryVelocity ?? 0) < 0) onClose();
  }

  @override
  Widget build(BuildContext context) {
    if (hasAction) {
      return GestureDetector(onVerticalDragEnd: _swipe, child: child);
    }
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => onClose(),
      child: IgnorePointer(child: child),
    );
  }
}
