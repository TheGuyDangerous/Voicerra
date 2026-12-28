import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';

class HomeVisibility {
  static const String leftMessage =
      'Listening stopped when you left the app. Your text is saved.';

  final ListeningController controller;
  final ValueChanged<String> onLeft;
  late final AppLifecycleListener _lifecycle;
  bool _wasListening = false;

  HomeVisibility(this.controller, {required this.onLeft}) {
    _lifecycle = AppLifecycleListener(onHide: _stop, onShow: _explain);
  }

  bool get isAppHidden {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused;
  }

  void update(BuildContext context) {
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    final isInView = isOnTop && Visibility.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.isInView.value = isInView;
    });
  }

  void _stop() {
    _wasListening = controller.isOn;
    controller.stop();
  }

  void _explain() {
    if (_wasListening) onLeft(leftMessage);
    _wasListening = false;
  }

  void dispose() => _lifecycle.dispose();
}
