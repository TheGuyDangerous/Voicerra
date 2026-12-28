enum NoteSource {
  typed('Typed', ''),
  spoken('Spoken', 'spoken'),
  recording('Recording', 'from a recording');

  final String label;
  final String phrase;

  const NoteSource(this.label, this.phrase);
}
