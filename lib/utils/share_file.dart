import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

Future<void> shareFile(
  BuildContext context,
  String path, {
  required String title,
  String? mimeType,
}) async {
  final box = context.findRenderObject()! as RenderBox;
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(path, mimeType: mimeType)],
      text: title,
      sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
    ),
  );
}
