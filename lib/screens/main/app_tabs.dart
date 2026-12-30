import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/screens/settings/settings_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';

const List<AppTab> appTabs = [
  AppTab(
    label: 'Home',
    icon: Icons.home_outlined,
    glassIcon: Iconsax.home_2_copy,
    page: HomeScreen(),
  ),
  AppTab(label: 'Voice', icon: Iconsax.sound_copy, page: VoiceScreen()),
  AppTab(
    label: 'Translate',
    icon: Iconsax.translate_copy,
    page: TranslateScreen(),
  ),
  AppTab(
    label: 'Recorder',
    icon: FluentIcons.record_12_regular,
    glassIcon: Iconsax.record_circle_copy,
    page: RecorderScreen(),
    isList: true,
  ),
  AppTab(
    label: 'Notes',
    icon: Iconsax.note_copy,
    page: NotesScreen(),
    isList: true,
    isLockable: true,
  ),
  AppTab(
    label: 'Settings',
    icon: Iconsax.setting_2_copy,
    page: SettingsScreen(),
    isList: true,
  ),
];
