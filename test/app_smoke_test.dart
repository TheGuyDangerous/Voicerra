import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/Screens/voice.dart';
import 'package:voicerra/main.dart';
import 'package:voicerra/theme/color_scheme.dart';

void main() {
  test('MyApp is the root widget', () {
    expect(const MyApp(), isA<StatelessWidget>());
  });

  testWidgets('home screen renders its shortcuts', (tester) async {
    tester.view.physicalSize = const Size(1600, 3200);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(colorScheme: darkColorScheme),
        home: const VoiceApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Nonstop Mode'), findsOneWidget);
    expect(find.text('Translate'), findsOneWidget);
    expect(find.text('Settings', skipOffstage: false), findsOneWidget);
    expect(find.text('Press the mic icon to start'), findsWidgets);
    expect(find.text('Accuracy: 100.0%'), findsOneWidget);
  });
}
