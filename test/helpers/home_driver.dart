import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

import 'app_driver.dart';
import 'fake_engine.dart';
import 'fake_microphone.dart';
import 'fake_texts.dart';
import 'installed_model.dart';

class HomeDriver {
  final FakeEngine engine = FakeEngine();
  final FakeMicrophone microphone = FakeMicrophone();
  final TextLibrary library;
  final ModelDownloads downloads;
  final Future<File?> Function()? pickAudio;
  late final ListeningController controller = ListeningController(
    engine: engine,
    microphone: microphone,
    library: library,
  );

  HomeDriver({
    bool isAllowed = true,
    bool hasModel = true,
    FakeTexts? texts,
    this.pickAudio,
  }) : downloads = fakeModels(isReady: hasModel),
       library = TextLibrary(texts ?? FakeTexts()) {
    SharedPreferences.setMockInitialValues({});
    mockChannel(
      'flutter.baseflow.com/permissions/methods',
      (_) => {7: isAllowed ? 1 : 0},
    );
  }

  Widget get screen => TabNavigator(
    navigatorKey: GlobalKey(),
    isSelected: true,
    tab: AppTab(label: 'Home', icon: Icons.home, page: home),
  );

  HomeScreen get home => HomeScreen(
    controller: controller,
    downloads: downloads,
    pickAudio: pickAudio ?? () async => null,
    openSound: FakeSound.new,
  );

  Future<void> tapMic(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Start listening'));
    for (int turn = 0; turn < 6; turn++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}
