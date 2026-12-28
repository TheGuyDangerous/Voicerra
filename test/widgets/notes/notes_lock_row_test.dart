import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/settings/notes_lock_row.dart';

import '../../helpers/app_driver.dart';
import '../../helpers/fake_phone.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} turns the lock on after an unlock', (
      tester,
    ) async {
      final phone = FakePhone();
      await phone.load(isOn: false);
      phone.answer = UnlockResult.noPhoneLock;
      await pumpScreen(
        tester,
        const Scaffold(body: NotesLockRow()),
        look: look,
      );
      expect(find.textContaining('does not encrypt'), findsOneWidget);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();
      expect(find.textContaining('has no screen lock'), findsOneWidget);
      expect(phone.lock.isOn, isFalse);

      phone.answer = UnlockResult.opened;
      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();
      expect(phone.lock.isOn, isTrue);
      expect(phone.lock.isLocked, isFalse);
      expect(phone.asked, 2);
    });
  }
}
