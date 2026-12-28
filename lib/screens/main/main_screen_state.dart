import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/main/app_tabs.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/widgets/common/studio/page_fade.dart';
import 'package:voicerra/widgets/main/bottom_bar.dart';
import 'package:voicerra/widgets/main/listening_strip.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

class MainScreenState extends State<MainScreen> {
  final List<GlobalKey<NavigatorState>> _navigators = [
    for (final _ in appTabs) GlobalKey<NavigatorState>(),
  ];
  int _selectedIndex = 0;

  void select(int index) {
    if (index == _selectedIndex) {
      _navigators[index].currentState?.popUntil((route) => route.isFirst);
    }
    setState(() => _selectedIndex = index);
  }

  void _openHome() {
    _navigators[0].currentState?.popUntil((route) => route.isFirst);
    setState(() => _selectedIndex = 0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isStudio = LookScope.of(context).look == Look.studio;
    final isUnderBar = isStudio || LiquidGlass.isAvailable;
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(
        systemNavigationBarColor: theme.colorScheme.surface,
      ),
      child: Scaffold(
        extendBody: isUnderBar,
        resizeToAvoidBottomInset: false,
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListeningStrip(
              controller: ListeningController.instance,
              onTap: _openHome,
            ),
            BottomBar(
              tabs: appTabs,
              selectedIndex: _selectedIndex,
              onSelected: select,
            ),
          ],
        ),
        body: Stack(
          children: [
            IndexedStack(
              index: _selectedIndex,
              children: [
                for (final (index, tab) in appTabs.indexed)
                  TabNavigator(
                    navigatorKey: _navigators[index],
                    isSelected: index == _selectedIndex,
                    page: tab.page,
                    isLockable: tab.isLockable,
                  ),
              ],
            ),
            if (isUnderBar)
              const Positioned(left: 0, right: 0, bottom: 0, child: PageFade()),
          ],
        ),
      ),
    );
  }
}
