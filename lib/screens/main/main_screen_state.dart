import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/widgets/main/bottom_bar.dart';

class MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final barColor = theme.colorScheme.onSecondary;
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(systemNavigationBarColor: barColor),
      child: Scaffold(
        backgroundColor: barColor,
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: BottomBar(
          selectedIndex: _selectedIndex,
          onSelected: (index) => setState(() => _selectedIndex = index),
        ),
        body: IndexedStack(
          index: _selectedIndex,
          children: const [
            HomeScreen(),
            TranscribeScreen(),
            RecorderScreen(),
            NotesScreen(),
          ],
        ),
      ),
    );
  }
}
