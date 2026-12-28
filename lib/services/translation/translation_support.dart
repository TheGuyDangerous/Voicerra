import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class TranslationSupport {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  static bool isAvailable = true;

  static Future<void> load() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    isAvailable = await _channel.invokeMethod<bool>('canTranslate') ?? false;
  }
}
