import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/settings/contributors_section.dart';
import 'package:voicerra/widgets/settings/links_section.dart';
import 'package:voicerra/widgets/settings/settings_tile.dart';
import 'package:voicerra/widgets/settings/speech_section.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            PageHeader(
              title: 'Settings',
              trailing: HeaderButton(
                icon: Iconsax.cpu_copy,
                tooltip: 'App version',
                onTap: () => showMessage(context, 'Voicerra $_version'),
              ),
            ),
            SettingsTile(
              icon: const Icon(Iconsax.cpu_copy),
              title: 'App Version',
              subtitle: _version,
            ),
            const SpeechSection(),
            const ContributorsSection(),
            const LinksSection(),
          ],
        ),
      ),
    );
  }
}
