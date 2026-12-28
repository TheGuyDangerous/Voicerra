import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/voice/live_reading.dart';

class LiveVisibility {
  final LiveReading live;
  late final AppLifecycleListener _lifecycle;

  LiveVisibility(this.live) {
    _lifecycle = AppLifecycleListener(onHide: live.pause);
  }

  void update(BuildContext context) {
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    if (isOnTop && Visibility.of(context)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => live.pause());
  }

  void dispose() => _lifecycle.dispose();
}
