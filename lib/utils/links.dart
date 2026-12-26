import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:voicerra/utils/messages.dart';

Future<void> openLink(BuildContext context, String url) async {
  final isOpened = await launchUrlString(
    url,
    mode: LaunchMode.externalApplication,
  );
  if (!isOpened && context.mounted) {
    showMessage(context, 'Could not open $url');
  }
}
