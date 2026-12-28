import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/services/app_licences.dart';
import 'package:voicerra/services/models/download_updates.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/notes_lock/notes_lock.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/theme/app_theme.dart';
import 'package:voicerra/theme/look_controller.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/fitted_page.dart';
import 'package:voicerra/widgets/common/keyboard_dismisser.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiquidGlass.load();
  await TranslationSupport.load();
  ModelDownloads.instance.restore().ignore();
  LicenseRegistry.addLicense(appLicences);
  final look = LookController();
  await look.load();
  await NotesLock.instance.load();
  runApp(MyApp(look: look));
}

class MyApp extends StatelessWidget {
  final LookController look;

  const MyApp({super.key, required this.look});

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
          builder: (context, child) =>
              FittedPage(child: KeyboardDismisser(child: child!)),
          home: const MainScreen(),
        ),
      ),
    );
  }
}
