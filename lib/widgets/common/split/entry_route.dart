import 'package:material_ui/material_ui.dart';
import 'package:voicerra/utils/window_layout.dart';
import 'package:voicerra/widgets/common/split/covered_entry.dart';
import 'package:voicerra/widgets/common/split/entry_barrier.dart';
import 'package:voicerra/widgets/common/split/entry_place.dart';
import 'package:voicerra/widgets/common/split/list_route.dart';

class EntryRoute<T> extends MaterialPageRoute<T> {
  final ListRoute list;
  final bool isFirstEntry;
  bool isBeside = false;

  EntryRoute({
    required this.list,
    required this.isFirstEntry,
    required WidgetBuilder builder,
  }) : super(
         builder: (context) =>
             EntryPlace(child: CoveredEntry(child: builder(context))),
       );

  @override
  bool get opaque => !isBeside;

  @override
  Duration get transitionDuration =>
      isBeside ? Duration.zero : super.transitionDuration;

  @override
  Duration get reverseTransitionDuration =>
      isBeside ? Duration.zero : super.reverseTransitionDuration;

  void _look() =>
      isBeside = WindowLayout.of(navigator!.context) == WindowLayout.wide;

  @override
  void install() {
    _look();
    super.install();
  }

  @override
  void changedExternalState() {
    _look();
    controller!
      ..duration = transitionDuration
      ..reverseDuration = reverseTransitionDuration;
    overlayEntries.first.opaque = opaque && animation!.isCompleted;
    super.changedExternalState();
  }

  @override
  void didComplete(T? result) {
    list.forget(this);
    super.didComplete(result);
  }

  @override
  EntryBarrier buildModalBarrier() => EntryBarrier(isBeside: isBeside);
}
