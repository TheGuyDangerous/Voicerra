import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';

import '../helpers/fake_app.dart';
import '../helpers/fake_phone.dart';

void main() {
  testWidgets('Notes asks every time it is opened', (tester) async {
    final phone = FakePhone();
    await phone.load();
    await pumpApp(tester);
    expect(phone.asked, 0);

    await openTab(tester, 'Notes');
    expect(phone.asked, 1);
    expect(find.byTooltip('New note'), findsOneWidget);

    await openTab(tester, 'Home');
    expect(phone.lock.isLocked, isTrue);

    phone.answer = UnlockResult.cancelled;
    await openTab(tester, 'Notes');
    expect(phone.asked, 2);
    expect(find.byTooltip('New note'), findsNothing);
    expect(find.text('Unlock'), findsOneWidget);
  });

  testWidgets('without the lock nothing is asked', (tester) async {
    final phone = FakePhone();
    await phone.load(isOn: false);
    await pumpApp(tester);
    await openTab(tester, 'Notes');
    expect(phone.asked, 0);
    expect(find.byTooltip('New note'), findsOneWidget);
  });
}
