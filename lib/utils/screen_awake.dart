import 'package:wakelock_plus/wakelock_plus.dart';

final Set<Object> _users = {};

void keepScreenOn(Object user, {required bool isNeeded}) {
  if (isNeeded) {
    _users.add(user);
  } else {
    _users.remove(user);
  }
  WakelockPlus.toggle(enable: _users.isNotEmpty).ignore();
}
