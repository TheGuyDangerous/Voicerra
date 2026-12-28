import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/main_screen.dart';
import 'package:voicerra/screens/welcome/welcome_screen.dart';
import 'package:voicerra/services/first_start.dart';

class StartScreen extends StatefulWidget {
  final bool isFirstStart;

  const StartScreen({super.key, required this.isFirstStart});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  late bool _showsWelcome = widget.isFirstStart;

  void _enter() {
    const FirstStart().finish().ignore();
    setState(() => _showsWelcome = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_showsWelcome) return WelcomeScreen(onDone: _enter);
    return const MainScreen();
  }
}
