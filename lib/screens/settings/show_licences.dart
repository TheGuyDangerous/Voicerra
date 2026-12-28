import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';

void showLicences(BuildContext context, String version) {
  const name = 'Voicerra';
  const licence = 'GPL-3.0';
  if (WindowLayout.of(context) == WindowLayout.phone) {
    return showLicensePage(
      context: context,
      applicationName: name,
      applicationVersion: version,
      applicationLegalese: licence,
      useRootNavigator: true,
    );
  }
  openEntry<void>(
    context,
    entry: 'licences',
    builder: (_) => LicensePage(
      applicationName: name,
      applicationVersion: version,
      applicationLegalese: licence,
    ),
  );
}
