import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/start_screen.dart';
import 'package:voicerra/screens/notes/note_pages.dart';
import 'package:voicerra/services/app_licences.dart';
import 'package:voicerra/services/first_start.dart';
import 'package:voicerra/services/models/download_updates.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/old_speech_model.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/theme/app_theme.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/fitted_page.dart';
import 'package:voicerra/widgets/common/keyboard_dismisser.dart';
import 'package:voicerra/widgets/notes/lock/note_pages_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiquidGlass.load();
  await TranslationSupport.load();
  final isFirstStart = await const FirstStart().isNow();
  _startDownloads().ignore();
  LicenseRegistry.addLicense(appLicences);
  final look = LookController();
  await look.load();
  await NotesLock.instance.load();
  runApp(MyApp(look: look, isFirstStart: isFirstStart));
}

Future<void> _startDownloads() async {
  await ModelDownloads.instance.restore();
  await ModelDownloads.instance.deleteOldSpeechModel();
}

class MyApp extends StatelessWidget {
  final LookController look;
  final bool isFirstStart;

  const MyApp({super.key, required this.look, this.isFirstStart = false});

  @override
  Widget build(BuildContext context) {
    return LookScope(
      controller: look,
      child: ListenableBuilder(
        listenable: look,
        builder: (context, _) => MaterialApp(
          title: 'Voicerra',
          debugShowCheckedModeBanner: false,
          theme: appTheme(look.look, look.colorTheme, Brightness.light),
          darkTheme: appTheme(look.look, look.colorTheme, Brightness.dark),
          themeMode: look.mode,
          themeAnimationStyle: AnimationStyle.noAnimation,
          builder: (context, child) => FittedPage(
            child: KeyboardDismisser(child: NotePagesGate(child: child!)),
          ),
          navigatorObservers: [NotePages.instance],
          home: StartScreen(isFirstStart: isFirstStart),
        ),
      ),
    );
  }
}
