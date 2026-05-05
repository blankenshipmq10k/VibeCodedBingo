import 'package:flutter/material.dart';
import '../models/bingo_square.dart';
import '../models/bingo_result.dart';
import '../services/bingo_card_generator.dart';
import '../services/bingo_checker.dart';
import '../widgets/bingo_card_grid.dart';

class BingoScreen extends StatefulWidget {
  const BingoScreen({super.key});

  @override
  State<BingoScreen> createState() => _BingoScreenState();
}

class _BingoScreenState extends State<BingoScreen> {
  static const _checker = BingoChecker();

  List<BingoSquare>? _squares;
  BingoResult _result = BingoResult.empty;
  bool _bingoAlertShown = false;

  void _generateCard() {
    setState(() {
      _squares = BingoCardGenerator.generate();
      _result = BingoResult.empty;
      _bingoAlertShown = false;
    });
  }

  void _tapSquare(int index) {
    final squares = _squares;
    if (squares == null) return;
    setState(() {
      squares[index].selected = !squares[index].selected;
      _result = _checker.check(squares);
    });
    if (_result.hasBingo && !_bingoAlertShown) {
      _bingoAlertShown = true;
      _showBingoDialog();
    }
  }

  void _clearMarks() {
    final squares = _squares;
    if (squares == null) return;
    setState(() {
      for (final s in squares) {
        if (!s.isFreeSpace) s.selected = false;
      }
      _result = _checker.check(squares);
      _bingoAlertShown = false;
    });
  }

  void _showBingoDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Text('🎉', style: TextStyle(fontSize: 40)),
        title: const Text(
          'OPERATIONAL BINGO\nDETECTED',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
        content: const Text(
          'BINGO! You have successfully leveraged cross-functional alignment.',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _generateCard();
            },
            child: const Text('Initialize New Matrix'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Acknowledge'),
          ),
        ],
      ),
    );
  }

  int get _markedCount => _squares?.where((s) => s.isMarked).length ?? 0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasCard = _squares != null;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      body: SafeArea(
        child: hasCard ? _buildCardView(colorScheme) : _buildLaunchView(colorScheme),
      ),
    );
  }

  Widget _buildCardView(ColorScheme colorScheme) {
    final hasBingo = _result.hasBingo;

    return Column(
      children: [
        // ── compact top bar ──
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              Text(
                'BINGO.EXE',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  color: colorScheme.primary,
                ),
              ),
              const Spacer(),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: hasBingo ? colorScheme.primary : colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      hasBingo ? Icons.emoji_events_rounded : Icons.grid_view_rounded,
                      size: 14,
                      color: hasBingo ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      hasBingo ? 'BINGO!' : '$_markedCount / 25',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: hasBingo ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ── grid fills everything ──
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: BingoCardGrid(
              squares: _squares!,
              winningIndexes: _result.winningIndexes,
              onSquareTap: _tapSquare,
            ),
          ),
        ),

        // ── compact bottom actions ──
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _clearMarks,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Reset Alignment State'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: _generateCard,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Calibrate Synergy'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLaunchView(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colorScheme.outline, width: 2),
              ),
              child: Icon(Icons.grid_view_rounded, size: 44, color: colorScheme.primary),
            ),
            const SizedBox(height: 20),
            Text(
              'Bingo.exe',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Generate your card.\nSurvive the meeting.\nAchieve alignment.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _generateCard,
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Initialize Bingo Matrix'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'v1.0.0 — Enterprise Edition',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: colorScheme.outlineVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
