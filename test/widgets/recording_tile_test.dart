import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/widgets/recorder/recording_tile.dart';

import '../helpers/app_driver.dart';

void main() {
  testWidgets('survives a file that was just deleted', (tester) async {
    await pumpScreen(
      tester,
      Scaffold(
        body: RecordingTile(
          recording: File('/gone/Lecture.wav'),
          player: PlayerController(),
          canPlay: true,
          onChanged: () {},
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Lecture'), findsOneWidget);
  });
}
