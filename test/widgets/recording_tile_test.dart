import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/widgets/recorder/recording_tile.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_player.dart';

void main() {
  late int changes;

  Future<void> pumpDeletedRecording(WidgetTester tester) {
    changes = 0;
    return pumpScreen(
      tester,
      Scaffold(
        body: RecordingTile(
          recording: File('/gone/Lecture.wav'),
          player: PlayerController(),
          canPlay: true,
          onChanged: () => changes++,
        ),
      ),
    );
  }

  Future<void> choose(WidgetTester tester, String action, String answer) async {
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(action));
    await tester.pumpAndSettle();
    await tester.tap(find.text(answer));
    await tester.pumpAndSettle();
    await pumpFiles(tester);
  }

  testWidgets('survives a file that was just deleted', (tester) async {
    await pumpDeletedRecording(tester);

    expect(tester.takeException(), isNull);
    expect(find.text('Lecture'), findsOneWidget);
  });

  testWidgets('says that it cannot be played', (tester) async {
    FakePlayer(canPlay: false);
    await pumpDeletedRecording(tester);

    await tester.tap(find.byTooltip('Play'));
    await pumpFiles(tester);

    expect(find.text('This recording could not be played.'), findsOneWidget);
  });

  testWidgets('says that it cannot be deleted', (tester) async {
    await pumpDeletedRecording(tester);

    await choose(tester, 'Delete', 'Yes');

    expect(find.text('The recording could not be deleted.'), findsOneWidget);
    expect(changes, 1);
  });

  testWidgets('says that it cannot be renamed', (tester) async {
    await pumpDeletedRecording(tester);

    await choose(tester, 'Rename', 'Save');

    expect(find.text('The recording could not be renamed.'), findsOneWidget);
    expect(changes, 1);
  });
}
