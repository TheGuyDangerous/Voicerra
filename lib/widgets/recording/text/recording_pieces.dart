import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/recording/text/recording_piece.dart';

class RecordingPieces extends StatelessWidget {
  final RecordingController controller;

  const RecordingPieces({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final list = SliverList.builder(
      itemCount: controller.pieces.length,
      itemBuilder: (_, index) =>
          RecordingPiece(controller: controller, index: index),
    );

    return ByLook(
      calm: list,
      studio: SliverPadding(
        padding: const EdgeInsets.only(top: 12),
        sliver: DecoratedSliver(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(20),
          ),
          sliver: SliverPadding(padding: const EdgeInsets.all(4), sliver: list),
        ),
      ),
    );
  }
}
