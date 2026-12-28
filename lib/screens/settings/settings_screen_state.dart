import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/look/look_sheet.dart';
import 'package:voicerra/widgets/settings/calm/calm_settings.dart';
import 'package:voicerra/widgets/settings/contributors_sheet.dart';
import 'package:voicerra/widgets/settings/studio/studio_settings.dart';

class SettingsScreenState extends State<SettingsScreen> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) setState(() => _version = info.version);
  }

  void _chooseLook() => showAppSheet<void>(context, const LookSheet());

  void _showContributors() =>
      showAppSheet<void>(context, const ContributorsSheet());

  void _showLicences() {
    showLicensePage(
      context: context,
      applicationName: 'Voicerra',
      applicationVersion: _version,
      applicationLegalese: 'GPL-3.0',
      useRootNavigator: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ByLook(
      calm: CalmSettings(
        version: _version,
        onLook: _chooseLook,
        onContributors: _showContributors,
        onLicences: _showLicences,
      ),
      studio: StudioSettings(
        version: _version,
        onLook: _chooseLook,
        onContributors: _showContributors,
        onLicences: _showLicences,
      ),
    );
  }
}
