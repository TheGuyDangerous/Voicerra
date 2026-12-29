import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/app_tabs.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/screens/notes/note_pages.dart';
import 'package:voicerra/widgets/main/main_frame.dart';

class MainScreenState extends State<MainScreen> {
  final List<GlobalKey<NavigatorState>> _navigators = [
    for (final _ in appTabs) GlobalKey<NavigatorState>(),
  ];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    NotePages.instance.isInNotes = false;
  }

  void _show(int index) {
    NotePages.instance.isInNotes = appTabs[index].isLockable;
    setState(() => _selectedIndex = index);
  }

  void select(int index) {
    if (index == _selectedIndex) {
      _navigators[index].currentState?.popUntil((route) => route.isFirst);
    }
    _show(index);
  }

  void _openHome() {
    _navigators[0].currentState?.popUntil((route) => route.isFirst);
    _show(0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(
        systemNavigationBarColor: theme.colorScheme.surface,
      ),
      child: MainFrame(
        tabs: appTabs,
        navigators: _navigators,
        selectedIndex: _selectedIndex,
        onSelected: select,
        onOpenHome: _openHome,
      ),
    );
  }
}
