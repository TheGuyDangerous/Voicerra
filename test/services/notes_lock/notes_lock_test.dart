import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

import '../../helpers/fake_phone.dart';

void main() {
  late FakePhone phone;

  setUp(() => phone = FakePhone());

  testWidgets('is off by default and never locks then', (tester) async {
    await phone.load(isOn: false);
    phone.leave(tester);
    phone.comeBack(tester);
    expect(phone.lock.isHidden, isFalse);
  });

  testWidgets('locks at the start and every time the app is left', (
    tester,
  ) async {
    await phone.load();
    expect(phone.lock.isLocked, isTrue);

    await phone.lock.unlock();
    expect(phone.lock.isLocked, isFalse);
    phone.leave(tester);
    expect(phone.lock.isLocked, isTrue);
    phone.comeBack(tester);
    expect(phone.lock.isLocked, isTrue);
  });

  testWidgets('is locked as soon as it is turned on', (tester) async {
    await phone.load(isOn: false);
    await phone.lock.turn(true);
    expect(phone.lock.isLocked, isTrue);
  });

  testWidgets('locks when turning it off was not allowed', (tester) async {
    await phone.load();
    await phone.lock.unlock();
    phone.answer = UnlockResult.cancelled;
    await phone.lock.turn(false);
    expect(phone.lock.isOn, isTrue);
    expect(phone.lock.isLocked, isTrue);
  });

  for (final isAnswerFirst in [true, false]) {
    testWidgets('a slow phone code does not lock again, $isAnswerFirst', (
      tester,
    ) async {
      final answer = Completer<void>();
      await phone.load();
      phone.wait = answer.future;
      final result = phone.lock.unlock();
      phone.leave(tester);
      if (isAnswerFirst) {
        answer.complete();
        await result;
      }
      phone.comeBack(tester);
      if (!isAnswerFirst) answer.complete();

      expect(await result, UnlockResult.opened);
      expect(phone.lock.isLocked, isFalse);
      expect(phone.asked, 1);
    });
  }

  testWidgets('stays locked after a failure and asks once at a time', (
    tester,
  ) async {
    await phone.load();
    phone.answer = UnlockResult.failed;
    final results = await Future.wait([
      phone.lock.unlock(),
      phone.lock.unlock(),
    ]);
    expect(results, [UnlockResult.failed, UnlockResult.cancelled]);
    expect(phone.asked, 1);
    expect(phone.lock.isLocked, isTrue);

    expect(await phone.lock.turn(false), UnlockResult.failed);
    expect(phone.lock.isOn, isTrue);
  });
}
