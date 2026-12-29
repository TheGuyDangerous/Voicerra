import 'package:flutter/services.dart';
import 'package:voicerra/services/app_icon/app_icon.dart';

class AppIconService {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  const AppIconService();

  Future<AppIcon> current() async {
    final name = await _channel.invokeMethod<String>('appIcon');
    return AppIcon.values.asNameMap()[name] ?? AppIcon.main;
  }

  Future<void> choose(AppIcon icon) {
    final name = icon == AppIcon.main ? null : icon.name;
    return _channel.invokeMethod<void>('setAppIcon', name);
  }
}
