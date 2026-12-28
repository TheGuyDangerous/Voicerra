import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';

String recorderTitle(BuildContext context) =>
    WindowLayout.of(context) == WindowLayout.wide
    ? 'New recording'
    : 'Recorder';
