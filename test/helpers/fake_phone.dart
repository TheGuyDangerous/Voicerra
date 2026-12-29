import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/services/notes_lock/phone_unlock.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

class FakePhone extends PhoneUnlock {
  UnlockResult answer = UnlockResult.opened;
  Future<void>? wait;
  int asked = 0;
  DateTime time = DateTime(2026);
  late final NotesLock lock = NotesLock(phone: this, now: () => time);

  @override
  Future<UnlockResult> ask(String reason) async {
    asked++;
    await wait;
    return answer;
  }

  Future<void> load({bool isOn = true}) async {
    SharedPreferences.setMockInitialValues({'notes_lock': isOn});
    final before = NotesLock.instance;
    NotesLock.instance = lock;
    await lock.load();
    addTearDown(() {
      NotesLock.instance = before;
      lock.dispose();
    });
  }

  void leave(WidgetTester tester) {
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
  }

  void comeBack(WidgetTester tester, {required int after}) {
    time = time.add(Duration(seconds: after));
    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  }
}
