import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

Future<void> copyToClipboard(String text) async {
  await Clipboard.setData(ClipboardData(text: text));
  await Fluttertoast.showToast(msg: '✓   Copied to Clipboard');
}
