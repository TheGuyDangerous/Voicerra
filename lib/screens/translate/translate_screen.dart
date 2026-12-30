import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

class TranslateScreen extends StatefulWidget {
  final TranslationEngine? engine;
  final ModelDownloads? downloads;

  const TranslateScreen({super.key, this.engine, this.downloads});

  @override
  State<TranslateScreen> createState() => TranslateScreenState();
}
