import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class BackgroundRecording {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  const BackgroundRecording();

  bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;

  Future<void> start() => _call('startRecordingService');

  Future<void> stop() => _call('stopRecordingService');

  Future<bool> isAllowed() async =>
      !_isAndroid || await _call('isRecordingServiceOn') == true;

  Future<Object?> _call(String method) async {
    if (!_isAndroid) return null;
    try {
      return await _channel.invokeMethod<Object>(method);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
