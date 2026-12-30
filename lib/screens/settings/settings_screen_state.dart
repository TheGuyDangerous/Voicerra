import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/screens/settings/show_licences.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/ready_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/split/show_panel.dart';
import 'package:voicerra/widgets/common/split/split_page.dart';
import 'package:voicerra/widgets/languages/choose_spoken_language.dart';
import 'package:voicerra/widgets/languages/spoken_language_sheet.dart';
import 'package:voicerra/widgets/look/look_sheet.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/settings/calm/calm_settings.dart';
import 'package:voicerra/widgets/settings/contributors_sheet.dart';
import 'package:voicerra/widgets/settings/studio/studio_settings.dart';

class SettingsScreenState extends State<SettingsScreen> {
  late final SettingsController _controller = SettingsController(
    widget.downloads ?? ModelDownloads.instance,
  );

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _chooseLook() =>
      showPanel<void>(context, const LookSheet(), entry: 'look');

  Future<void> _chooseLanguage() async {
    final downloads = _controller.downloads;
    if (WindowLayout.of(context) != WindowLayout.wide) {
      await chooseSpokenLanguage(context, downloads);
      return;
    }
    final ready = await readyLanguages(downloads.store);
    if (!mounted) return;
    final panel = SpokenLanguageSheet(
      ready: ready,
      onSelected: (next) => takeSpokenLanguage(context, next, downloads),
    );
    await showPanel<void>(context, panel, entry: 'language');
  }

  void _showContributors() =>
      showPanel<void>(context, const ContributorsSheet(), entry: 'people');

  void _showModel(PhoneModel model) {
    showPanel<void>(
      context,
      ModelSheet(
        model: model,
        downloads: _controller.downloads,
        isInstalled: _controller.isReady(model),
      ),
      entry: model.id,
    );
  }

  void _showLicences() => showLicences(context, _controller.version);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_controller, SpeechSettings.instance]),
      builder: (context, _) => SplitPage(
        hint: const LookSheet(),
        list: ByLook(
          calm: CalmSettings(
            controller: _controller,
            onLook: _chooseLook,
            onModel: _showModel,
            onLanguage: _chooseLanguage,
            onContributors: _showContributors,
            onLicences: _showLicences,
          ),
          studio: StudioSettings(
            controller: _controller,
            onLook: _chooseLook,
            onModel: _showModel,
            onLanguage: _chooseLanguage,
            onContributors: _showContributors,
            onLicences: _showLicences,
          ),
        ),
      ),
    );
  }
}
