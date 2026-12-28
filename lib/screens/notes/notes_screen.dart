import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/notes_screen_state.dart';
import 'package:voicerra/services/notes_library.dart';

class NotesScreen extends StatefulWidget {
  final NotesLibrary? library;

  const NotesScreen({super.key, this.library});

  @override
  State<NotesScreen> createState() => NotesScreenState();
}
