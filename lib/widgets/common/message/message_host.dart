import 'package:material_ui/material_ui.dart';
import 'package:voicerra/widgets/common/message/message_action.dart';
import 'package:voicerra/widgets/common/message/message_host_state.dart';

class MessageHost extends StatefulWidget {
  final String message;
  final MessageAction? action;
  final VoidCallback onGone;

  const MessageHost({
    super.key,
    required this.message,
    required this.onGone,
    this.action,
  });

  @override
  State<MessageHost> createState() => MessageHostState();
}
