class BingoSquare {
  final String text;
  final bool isFreeSpace;
  bool selected;

  BingoSquare({
    required this.text,
    this.isFreeSpace = false,
    bool? selected,
  }) : selected = selected ?? isFreeSpace;

  bool get isMarked => selected || isFreeSpace;
}
