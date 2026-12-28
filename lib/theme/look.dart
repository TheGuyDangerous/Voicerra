enum Look {
  calm('Calm', pageEdge: 28, gap: 0),
  studio('Studio', pageEdge: 20, gap: 12);

  final String label;
  final double pageEdge;
  final double gap;

  const Look(this.label, {required this.pageEdge, required this.gap});
}
