import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/screen_awake.dart';

void main() {
  testWidgets('the screen stays on until nobody needs it', (tester) async {
    const codec = StandardMessageCodec();
    int toggles = 0;
    ByteData? last;
    tester.binding.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface'
      '.WakelockPlusApi.toggle',
      (message) async {
        toggles++;
        last = message;
        return codec.encodeMessage([null]);
      },
    );
    Future<Uint8List> toggle(Object user, bool isNeeded) async {
      keepScreenOn(user, isNeeded: isNeeded);
      await tester.pump();
      return last!.buffer.asUint8List();
    }

    final on = await toggle('recording', true);
    expect(await toggle('file', true), on);
    expect(await toggle('file', false), on);
    expect(await toggle('recording', false), isNot(on));
    expect(toggles, 4);
  });
}
