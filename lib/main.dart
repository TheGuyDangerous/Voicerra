import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/services/models/download_updates.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/theme/app_theme.dart';
import 'package:voicerra/theme/color_scheme.dart';
import 'package:voicerra/widgets/common/keyboard_dismisser.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  ModelDownloads.instance.restore().ignore();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voicerra',
      debugShowCheckedModeBanner: false,
      theme: appTheme(lightColorScheme),
      darkTheme: appTheme(darkColorScheme),
      builder: (context, child) => KeyboardDismisser(child: child!),
      home: const MainScreen(),
    );
  }
}
