enum Look {
  calm('Calm', pageEdge: 28, pageTop: 20, gap: 0),
  studio('Studio', pageEdge: 20, pageTop: 25, gap: 12);

  final String label;
  final double pageEdge;
  final double pageTop;
  final double gap;

  const Look(
    this.label, {
    required this.pageEdge,
    required this.pageTop,
    required this.gap,
  });
}
