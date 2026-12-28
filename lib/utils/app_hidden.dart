import 'package:flutter/widgets.dart';

bool get isAppHidden {
  final state = WidgetsBinding.instance.lifecycleState;
  return state == AppLifecycleState.hidden || state == AppLifecycleState.paused;
}
