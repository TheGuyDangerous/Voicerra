import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/settings/language_sheet.dart';
import 'package:voicerra/widgets/settings/settings_tile.dart';
import 'package:voicerra/widgets/settings/speech_section.dart';

class SpeechSectionState extends State<SpeechSection> {
  String _language = '';
  bool _isInstalled = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final language = await const SpeechSettings().loadLanguage();
    final store = ModelDownloads.instance.store;
    final isInstalled = await store.isInstalled(speechModel);
    if (!mounted) return;
    setState(() {
      _language = language;
      _isInstalled = isInstalled;
    });
  }

  Future<void> _openModel() async {
    await showModelSheet(context, ModelDownloads.instance);
    await _load();
  }

  Future<void> _pickLanguage() async {
    final language = await showLanguageSheet(context, _language);
    if (language == null) return;
    await const SpeechSettings().saveLanguage(language);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SettingsTile(
          icon: const Icon(Icons.graphic_eq),
          title: 'Speech model',
          subtitle: _isInstalled ? 'Ready to use' : 'Not on this phone yet',
          onTap: _openModel,
        ),
        SettingsTile(
          icon: const Icon(Icons.language),
          title: 'Spoken language',
          subtitle: spokenLanguages[_language] ?? '',
          onTap: _pickLanguage,
        ),
      ],
    );
  }
}
