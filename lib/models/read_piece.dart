class ReadPiece {
  final int end;
  final Duration time;

  const ReadPiece(this.end, this.time);

  factory ReadPiece.fromJson(Object? json) {
    final [end as int, time as int] = json as List;
    return ReadPiece(end, Duration(milliseconds: time));
  }

  List<int> toJson() => [end, time.inMilliseconds];
}
