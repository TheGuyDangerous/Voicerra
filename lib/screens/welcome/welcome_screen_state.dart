import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/welcome/welcome_screen.dart';
import 'package:voicerra/widgets/welcome/look_page.dart';
import 'package:voicerra/widgets/welcome/privacy_page.dart';
import 'package:voicerra/widgets/welcome/uses_page.dart';
import 'package:voicerra/widgets/welcome/welcome_dock.dart';

class WelcomeScreenState extends State<WelcomeScreen> {
  static const List<Widget> _pages = [UsesPage(), PrivacyPage(), LookPage()];

  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    final next = _index + 1;
    if (next == _pages.length) return widget.onDone();
    if (MediaQuery.disableAnimationsOf(context)) {
      return _controller.jumpToPage(next);
    }
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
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
      child: Scaffold(
        body: PageView(
          controller: _controller,
          onPageChanged: (index) => setState(() => _index = index),
          children: _pages,
        ),
        bottomNavigationBar: WelcomeDock(
          index: _index,
          count: _pages.length,
          onSkip: widget.onDone,
          onNext: _next,
        ),
      ),
    );
  }
}
