import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/services/models/model_downloads.dart';

import 'app_driver.dart';
import 'fake_engine.dart';
import 'fake_microphone.dart';
import 'installed_model.dart';

class HomeDriver {
  final FakeEngine engine = FakeEngine();
  final FakeMicrophone microphone = FakeMicrophone();
  final ModelDownloads downloads;

  HomeDriver({bool isAllowed = true, bool hasModel = true})
    : downloads = fakeModels(isReady: hasModel) {
    SharedPreferences.setMockInitialValues({});
    mockChannel(
      'flutter.baseflow.com/permissions/methods',
      (_) => {7: isAllowed ? 1 : 0},
    );
  }

  HomeScreen get screen =>
      HomeScreen(engine: engine, microphone: microphone, downloads: downloads);

  Future<void> tapMic(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Start listening'));
    for (int turn = 0; turn < 6; turn++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}
