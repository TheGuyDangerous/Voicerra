import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/models/steady_work.dart';

void main() {
  testWidgets('sentences right after each other are one work', (tester) async {
    final work = SteadyWork()..start();
    bool isOver = false;
    work.over!.then((_) => isOver = true).ignore();

    work.end();
    await tester.pump(const Duration(seconds: 1));
    work.start();
    await tester.pump(const Duration(seconds: 5));
    expect(isOver, isFalse);

    work.end();
    await tester.pump(const Duration(seconds: 2));
    expect((isOver, work.over), (true, null));
  });

  test('the last work is over at once', () {
    final work = SteadyWork()..start();
    work.end(isLast: true);
    expect(work.over, isNull);
  });
}
