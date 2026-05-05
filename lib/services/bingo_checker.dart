import '../models/bingo_result.dart';
import '../models/bingo_square.dart';

class BingoChecker {
  final int gridSize;

  const BingoChecker({this.gridSize = 5});

  List<List<int>> _winningLines() {
    final lines = <List<int>>[];

    for (int r = 0; r < gridSize; r++) {
      lines.add([for (int c = 0; c < gridSize; c++) r * gridSize + c]);
    }

    for (int c = 0; c < gridSize; c++) {
      lines.add([for (int r = 0; r < gridSize; r++) r * gridSize + c]);
    }

    lines.add([for (int i = 0; i < gridSize; i++) i * gridSize + i]);
    lines.add([for (int i = 0; i < gridSize; i++) i * gridSize + (gridSize - 1 - i)]);

    return lines;
  }

  BingoResult check(List<BingoSquare> squares) {
    final lines = _winningLines();
    final winningIndexes = <int>{};

    for (final line in lines) {
      if (line.every((i) => squares[i].isMarked)) {
        winningIndexes.addAll(line);
      }
    }

    return BingoResult(
      hasBingo: winningIndexes.isNotEmpty,
      winningIndexes: winningIndexes,
    );
  }
}
