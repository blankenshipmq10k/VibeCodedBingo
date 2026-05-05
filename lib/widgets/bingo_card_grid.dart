import 'package:flutter/material.dart';
import '../models/bingo_square.dart';
import 'bingo_square_tile.dart';

class BingoCardGrid extends StatelessWidget {
  final List<BingoSquare> squares;
  final Set<int> winningIndexes;
  final void Function(int index) onSquareTap;

  const BingoCardGrid({
    super.key,
    required this.squares,
    required this.winningIndexes,
    required this.onSquareTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: squares.length,
      itemBuilder: (context, index) {
        return BingoSquareTile(
          square: squares[index],
          isWinning: winningIndexes.contains(index),
          onTap: () => onSquareTap(index),
        );
      },
    );
  }
}
