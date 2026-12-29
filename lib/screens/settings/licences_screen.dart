import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/app_licences.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/panel_subtitle.dart';
import 'package:voicerra/widgets/settings/licences_list.dart';

class LicencesScreen extends StatefulWidget {
  final String version;

  const LicencesScreen({super.key, required this.version});

  @override
  State<LicencesScreen> createState() => _LicencesScreenState();
}

class _LicencesScreenState extends State<LicencesScreen> {
  final Future<Map<String, List<LicenseEntry>>> _licences = licencesByName();

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Licences',
      button: SizedBox(height: HeaderButton.size),
      mostWidth: 560,
      sliver: FutureBuilder(
        future: _licences,
        builder: (context, found) => LicencesList(licences: found.data ?? {}),
      ),
      children: [
        PanelSubtitle(
          text:
              'Voicerra ${widget.version} is free under GPL-3.0. '
              'These are the licences of all its parts.',
        ),
      ],
    );
  }
}
