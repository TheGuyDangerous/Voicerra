import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/settings/settings_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';

class SettingsScreen extends StatefulWidget {
  final ModelDownloads? downloads;

  const SettingsScreen({super.key, this.downloads});

  @override
  State<SettingsScreen> createState() => SettingsScreenState();
}
