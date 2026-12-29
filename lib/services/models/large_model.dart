import 'package:flutter/foundation.dart';

abstract class LargeModel {
  final ValueNotifier<bool> isWaiting = ValueNotifier(false);

  Future<void>? get work => null;

  Future<void> leave();
}
