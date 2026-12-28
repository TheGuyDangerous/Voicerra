import 'package:flutter/services.dart';

class PhoneStorage {
  static const MethodChannel _channel = MethodChannel('com.voicerra/device');

  const PhoneStorage();

  Future<int?> freeBytes() => _ask<int>('freeBytes');

  Future<bool> hasRoomFor(int bytes) async {
    final free = await freeBytes();
    return free == null || free >= bytes;
  }

  Future<bool> hasLostDownloads() async =>
      await _ask<bool>('hasTransferJobs') == false;

  Future<T?> _ask<T>(String question) async {
    try {
      return await _channel.invokeMethod<T>(question);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}
