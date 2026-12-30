import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/texts/all_texts_state.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

Future<void> openAllTexts(
  BuildContext context,
  LiveTranslation live,
  ValueChanged<BuildContext> onOpenFile, {
  bool isSearch = false,
}) {
  return Navigator.of(context).push(
    ListRoute(
      builder: (_) => AllTextsScreen(
        live: live,
        onOpenFile: onOpenFile,
        isSearch: isSearch,
      ),
    ),
  );
}

class AllTextsScreen extends StatefulWidget {
  final LiveTranslation live;
  final ValueChanged<BuildContext> onOpenFile;
  final bool isSearch;

  const AllTextsScreen({
    super.key,
    required this.live,
    required this.onOpenFile,
    this.isSearch = false,
  });

  @override
  State<AllTextsScreen> createState() => AllTextsState();
}
