import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/panel_page.dart';
import 'package:voicerra/widgets/recording/recording_view.dart';

import '../helpers/app_driver.dart';
import '../helpers/recorder_tab.dart';
import '../helpers/split_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} trims beside the list', (tester) async {
      await RecorderTab().open(tester, size: sideways, look: look);
      await tester.tap(find.text('Whales'));
      await pumpFiles(tester);
      final page = tester.widget<RecordingView>(find.byType(RecordingView));
      page.actions.onTrim();
      await pumpFiles(tester);

      expect(find.widgetWithText(PanelPage, 'Trim'), findsOneWidget);
      expect(find.byType(RecordingView), findsNothing);
      expect(find.text('Song'), findsOneWidget);
      await tester.tap(find.text('Song'));
      await pumpFiles(tester);
      expect(find.byType(PanelPage), findsNothing);
      expect(find.byType(RecordingScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('${look.label} reads beside the list', (tester) async {
      final tab = RecorderTab();
      await tab.open(tester, size: sideways, look: look);
      await tester.tap(find.text('Whales'));
      await pumpFiles(tester);
      await tab.read(tester, 'Whales sing at night.');

      final page = tester.state(find.byType(VoiceScreen));
      expect(find.text('Song'), findsOneWidget);
      expect(find.text('The audio you make is kept here.'), findsNothing);
      expect(tester.takeException(), isNull);
      for (final size in [upright, phone, sideways]) {
        await resize(tester, size);
        expect(tester.state(find.byType(VoiceScreen)), page);
        expect(tester.takeException(), isNull);
      }
    });
  }
}
