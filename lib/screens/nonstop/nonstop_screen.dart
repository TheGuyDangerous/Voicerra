import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/nonstop/nonstop_screen_state.dart';
import 'package:voicerra/services/deepgram_service.dart';

class NonstopScreen extends StatefulWidget {
  final DeepgramService? service;

  const NonstopScreen({super.key, this.service});

  @override
  State<NonstopScreen> createState() => NonstopScreenState();
}
