import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';

class LiveVisibility {
  final VoiceController controller;
  late final AppLifecycleListener _lifecycle;

  LiveVisibility(this.controller) {
    _lifecycle = AppLifecycleListener(onHide: controller.live.pause);
  }

  void update(BuildContext context) {
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    if (isOnTop && Visibility.of(context)) {
      controller.choice.load().ignore();
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => controller.live.pause(),
    );
  }

  void dispose() => _lifecycle.dispose();
}
