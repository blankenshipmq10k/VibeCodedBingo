import 'dart:math';
import '../models/bingo_square.dart';
import '../data/phrase_bank.dart';

class BingoCardGenerator {
  static List<BingoSquare> generate({int seed = -1}) {
    final rng = seed >= 0 ? Random(seed) : Random();
    final shuffled = List<String>.from(phraseBank)..shuffle(rng);
    final phrases = shuffled.take(24).toList();

    final squares = phrases
        .map((p) => BingoSquare(text: p))
        .toList();

    squares.insert(
      12,
      BingoSquare(text: "You're on mute", isFreeSpace: true),
    );

    return squares;
  }
}
