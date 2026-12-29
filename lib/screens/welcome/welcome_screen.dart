import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/welcome/welcome_screen_state.dart';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onDone;

  const WelcomeScreen({super.key, required this.onDone});

  @override
  State<WelcomeScreen> createState() => WelcomeScreenState();
}
