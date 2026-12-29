import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/message/message_host.dart';
import 'package:voicerra/widgets/common/message/message_pill.dart';
import 'package:voicerra/widgets/common/message/message_touch.dart';

class MessageHostState extends State<MessageHost>
    with SingleTickerProviderStateMixin {
  static const double _belowHeader = 84;

  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _motion,
    curve: Curves.easeOutCubic,
  );
  late final Animation<Offset> _place = Tween(
    begin: const Offset(0, -0.6),
    end: Offset.zero,
  ).animate(_curve);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _motion.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final hasAction = widget.action != null;
    if (hasAction && MediaQuery.accessibleNavigationOf(context)) return;
    _timer ??= Timer(Duration(seconds: hasAction ? 6 : 4), _close);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _motion.dispose();
    super.dispose();
  }

  Future<void> _close() async {
    _timer?.cancel();
    await _motion.reverse();
    if (mounted) widget.onGone();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, _belowHeader, 12, 12),

        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: FadeTransition(
            opacity: _curve,
            child: SlideTransition(
              position: _place,
              child: MessageTouch(
                hasAction: widget.action != null,
                onClose: _close,
                child: Semantics(
                  liveRegion: true,
                  child: MessagePill(
                    message: widget.message,
                    action: widget.action,
                    onClose: _close,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
