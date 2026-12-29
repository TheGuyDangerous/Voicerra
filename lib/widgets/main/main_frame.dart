import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/theme/look_scope.dart';
import 'package:voicerra/utils/liquid_glass.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/main/frame_body.dart';
import 'package:voicerra/widgets/main/phone_bars.dart';
import 'package:voicerra/widgets/main/side_bar.dart';
import 'package:voicerra/widgets/main/tab_pages.dart';

class MainFrame extends StatelessWidget {
  final List<AppTab> tabs;
  final List<GlobalKey<NavigatorState>> navigators;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onOpenHome;

  const MainFrame({
    super.key,
    required this.tabs,
    required this.navigators,
    required this.selectedIndex,
    required this.onSelected,
    required this.onOpenHome,
  });

  @override
  Widget build(BuildContext context) {
    final isPhone = WindowLayout.of(context) == WindowLayout.phone;
    final isStudio = LookScope.of(context).look == Look.studio;
    final isUnderBar = isPhone && (isStudio || LiquidGlass.isAvailable);
    final bars = PhoneBars(
      tabs: tabs,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
      onOpenHome: onOpenHome,
    );
    final side = SideBar(
      tabs: tabs,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
      onOpenHome: onOpenHome,
    );
    final pages = TabPages(
      tabs: tabs,
      navigators: navigators,
      selectedIndex: selectedIndex,
    );

    return Scaffold(
      extendBody: isUnderBar,
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: isPhone ? bars : null,
      body: FrameBody(
        side: isPhone ? null : side,
        pages: pages,
        isUnderBar: isUnderBar,
      ),
    );
  }
}
