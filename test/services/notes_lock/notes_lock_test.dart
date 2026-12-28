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
    phone.comeBack(tester, after: 3600);
    expect(phone.lock.isHidden, isFalse);
  });

  testWidgets('locks at the start and after a longer time away', (
    tester,
  ) async {
    await phone.load();
    expect(phone.lock.isLocked, isTrue);

    await phone.lock.unlock();
    phone.leave(tester);
    phone.comeBack(tester, after: 29);
    expect(phone.lock.isLocked, isFalse);

    phone.leave(tester);
    phone.comeBack(tester, after: 30);
    expect(phone.lock.isLocked, isTrue);
  });

  testWidgets('locks when the clock of the phone was set back', (tester) async {
    await phone.load();
    await phone.lock.unlock();
    phone.leave(tester);
    phone.comeBack(tester, after: -60);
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
      phone.comeBack(tester, after: 90);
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
