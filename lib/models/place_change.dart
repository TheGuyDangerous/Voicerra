import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/text_place.dart';

enum PlaceChange {
  pin(
    Icons.push_pin_outlined,
    'Pin',
    'Keep it at the top of Home',
    TextPlace.pinned,
  ),
  unpin(
    Icons.push_pin_outlined,
    'Unpin',
    'Back to its place by date',
    TextPlace.latest,
  ),
  archive(
    Icons.archive_outlined,
    'Archive',
    'Away from Home, but not deleted',
    TextPlace.archived,
  ),
  putBack(
    Icons.archive_outlined,
    'Put back',
    'Show it with your texts again',
    TextPlace.latest,
  );

  final IconData icon;
  final String title;
  final String subtitle;
  final TextPlace place;

  const PlaceChange(this.icon, this.title, this.subtitle, this.place);

  static List<PlaceChange> of(TextPlace place) => switch (place) {
    TextPlace.latest => [pin, archive],
    TextPlace.pinned => [unpin, archive],
    TextPlace.archived => [putBack],
  };
}
