import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:voicerra/utils/app_hidden.dart';

class GpuRest {
  final VoidCallback onStart;
  late final AppLifecycleListener _listener;
  Completer<void>? _over;

  GpuRest({required this.onStart}) {
    if (isAppHidden) _start();
    _listener = AppLifecycleListener(onHide: _start, onShow: _end);
  }

  Future<void> get over async => _over?.future;

  void dispose() {
    _listener.dispose();
    _end();
  }

  void _start() {
    if (defaultTargetPlatform != TargetPlatform.iOS) return;
    _over ??= Completer();
    onStart();
  }

  void _end() {
    _over?.complete();
    _over = null;
  }
}
