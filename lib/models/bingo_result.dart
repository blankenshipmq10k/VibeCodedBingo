class BingoResult {
  final bool hasBingo;
  final Set<int> winningIndexes;

  const BingoResult({
    required this.hasBingo,
    required this.winningIndexes,
  });

  static const empty = BingoResult(hasBingo: false, winningIndexes: {});
}
