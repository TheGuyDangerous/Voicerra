import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

import '../../helpers/fake_phone.dart';

void main() {
  late FakePhone phone;

  setUp(() => phone = FakePhone());

  Future<bool?> stored() async =>
      (await SharedPreferences.getInstance()).getBool('notes_lock');

  testWidgets('a phone without a screen lock cannot turn it on', (
    tester,
  ) async {
    await phone.load(isOn: false);
    phone.answer = UnlockResult.noPhoneLock;
    await phone.lock.turn(true);
    expect(phone.lock.isOn, isFalse);
    expect(await stored(), isFalse);
  });

  testWidgets('opens the notes when the phone lock is gone', (tester) async {
    await phone.load();
    phone.answer = UnlockResult.noPhoneLock;
    await phone.lock.unlock();
    expect(phone.lock.isHidden, isFalse);
    expect(await stored(), isFalse);
  });
}
