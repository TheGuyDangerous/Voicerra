import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class AppPreview {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  const AppPreview();

  Future<void> hide(bool isHidden) async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      await _channel.invokeMethod<void>('hidePreview', isHidden);
    } on PlatformException {
      return;
    } on MissingPluginException {
      return;
    }
  }
}
