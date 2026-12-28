import 'package:material_ui/material_ui.dart';

class RecorderMotion extends StatefulWidget {
  final Widget Function(Animation<double> motion) builder;

  const RecorderMotion({super.key, required this.builder});

  @override
  State<RecorderMotion> createState() => _RecorderMotionState();
}

class _RecorderMotionState extends State<RecorderMotion>
    with SingleTickerProviderStateMixin {
  static const int _rounds = 5;

  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  );
  bool _canMove = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final canMove =
        Visibility.of(context) && !MediaQuery.disableAnimationsOf(context);
    if (canMove == _canMove) return;
    _canMove = canMove;
    if (canMove) {
      _motion.repeat(count: _rounds);
    } else {
      _motion.value = 0;
    }
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_motion);
}
