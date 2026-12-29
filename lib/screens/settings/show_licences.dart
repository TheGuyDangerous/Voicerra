import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/settings/licences_screen.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

void showLicences(BuildContext context, String version) {
  if (WindowLayout.of(context) == WindowLayout.phone) {
    return showLicensePage(
      context: context,
      applicationName: 'Voicerra',
      applicationVersion: version,
      applicationLegalese: 'GPL-3.0',
      useRootNavigator: true,
    );
  }
  openEntry<void>(
    context,
    entry: 'licences',
    builder: (_) => LicencesScreen(version: version),
  );
}
