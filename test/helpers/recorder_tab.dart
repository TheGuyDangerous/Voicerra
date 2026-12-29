import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';
import 'package:voicerra/widgets/recording/recording_view.dart';

import 'app_driver.dart';
import 'fake_player.dart';
import 'fake_recorder.dart';
import 'fake_recordings.dart';

class RecorderTab {
  final FakeRecorder recorder = FakeRecorder();
  final FakePlayer player = FakePlayer(canPlay: true);
  final RecordingsDriver recordings = RecordingsDriver();

  Future<void> open(
    WidgetTester tester, {
    required Size size,
    Look look = Look.calm,
  }) async {
    for (final name in ['Whales', 'Song']) {
      RecordingsDriver.record(recorder.folder, name);
    }
    final tab = AppTab(
      label: 'Recorder',
      icon: Icons.mic,
      page: RecorderScreen(texts: recordings.texts),
      isList: true,
    );
    await pumpScreen(
      tester,
      TabNavigator(navigatorKey: GlobalKey(), isSelected: true, tab: tab),
      size: size,
      look: look,
    );
    await pumpFiles(tester);
  }

  Future<void> record(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
  }

  Future<void> read(WidgetTester tester, String words) async {
    openVoice(
      tester.element(find.byType(RecordingView)),
      'Whales',
      words,
    ).ignore();
    await pumpFiles(tester);
  }
}
