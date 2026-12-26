import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/nonstop/nonstop_screen.dart';
import 'package:voicerra/services/deepgram_service.dart';

import '../helpers/app_driver.dart';

class FakeDeepgramService extends DeepgramService {
  late ValueChanged<String> onText;
  bool isRunning = false;

  @override
  bool get hasKey => true;

  @override
  Future<void> start({
    required ValueChanged<String> onText,
    required VoidCallback onFailed,
  }) async {
    this.onText = onText;
    isRunning = true;
  }

  @override
  Future<void> stop() async => isRunning = false;
}

void main() {
  const permissions = 'flutter.baseflow.com/permissions/methods';

  testWidgets('says that the key is missing', (tester) async {
    await pumpScreen(tester, const NonstopScreen());

    await tester.tap(find.byTooltip('Start'));
    await tester.pump();

    expect(find.text('Nonstop mode needs a Deepgram key.'), findsOneWidget);
  });

  testWidgets('says that the microphone is denied', (tester) async {
    mockChannel(permissions, (_) => {7: 0});
    final service = FakeDeepgramService();
    await pumpScreen(tester, NonstopScreen(service: service));

    await tester.tap(find.byTooltip('Start'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Voicerra cannot hear you'), findsOneWidget);
    expect(service.isRunning, isFalse);
  });

  testWidgets('collects the text and stops when the page is left', (
    tester,
  ) async {
    mockChannel(permissions, (_) => {7: 1});
    final service = FakeDeepgramService();
    await pumpScreen(tester, NonstopScreen(service: service));
    await tester.tap(find.byTooltip('Start'));
    await tester.pumpAndSettle();

    service.onText('hello');
    service.onText('there');
    await tester.pump();
    expect(find.text('hello there'), findsOneWidget);
    expect(service.isRunning, isTrue);

    await tester.pumpWidget(const SizedBox());
    expect(service.isRunning, isFalse);
  });

  testWidgets('stops in the background', (tester) async {
    mockChannel(permissions, (_) => {7: 1});
    final service = FakeDeepgramService();
    await pumpScreen(tester, NonstopScreen(service: service));
    await tester.tap(find.byTooltip('Start'));
    await tester.pumpAndSettle();

    sendToBackground(tester);

    expect(service.isRunning, isFalse);
  });
}
