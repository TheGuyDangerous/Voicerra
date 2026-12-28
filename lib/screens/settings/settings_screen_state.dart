import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/screens/settings/settings_controller.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/languages/language_sheet.dart';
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

  void _chooseLook() => showAppSheet<void>(context, const LookSheet());

  void _chooseLanguage() => chooseSpokenLanguage(context);

  void _showContributors() =>
      showAppSheet<void>(context, const ContributorsSheet());

  void _showModel(PhoneModel model) {
    showAppSheet<bool>(
      context,
      ModelSheet(
        model: model,
        downloads: _controller.downloads,
        isInstalled: _controller.isReady(model),
      ),
    );
  }

  void _showLicences() {
    showLicensePage(
      context: context,
      applicationName: 'Voicerra',
      applicationVersion: _controller.version,
      applicationLegalese: 'GPL-3.0',
      useRootNavigator: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([_controller, SpeechSettings.instance]),
      builder: (context, _) => ByLook(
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
    );
  }
}
