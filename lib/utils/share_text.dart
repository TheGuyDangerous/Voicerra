import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

Future<void> shareText(
  BuildContext context,
  String text, {
  required String title,
}) async {
  final box = context.findRenderObject()! as RenderBox;
  await SharePlus.instance.share(
    ShareParams(
      text: text,
      subject: title,
      sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
    ),
  );
}
