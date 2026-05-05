import 'package:flutter/material.dart';
import '../models/bingo_square.dart';

class BingoSquareTile extends StatelessWidget {
  final BingoSquare square;
  final bool isWinning;
  final VoidCallback? onTap;

  const BingoSquareTile({
    super.key,
    required this.square,
    this.isWinning = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color bgColor;
    Color textColor;
    Border? border;

    if (square.isFreeSpace) {
      bgColor = colorScheme.tertiary;
      textColor = colorScheme.onTertiary;
    } else if (isWinning && square.isMarked) {
      bgColor = colorScheme.primary;
      textColor = colorScheme.onPrimary;
    } else if (square.isMarked) {
      bgColor = colorScheme.secondaryContainer;
      textColor = colorScheme.onSecondaryContainer;
      border = Border.all(color: colorScheme.secondary, width: 2);
    } else {
      bgColor = colorScheme.surface;
      textColor = colorScheme.onSurface;
      border = Border.all(color: colorScheme.outlineVariant, width: 1);
    }

    return GestureDetector(
      onTap: square.isFreeSpace ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: border,
          boxShadow: isWinning && square.isMarked
              ? [BoxShadow(color: colorScheme.primary.withValues(alpha: 0.4), blurRadius: 6, spreadRadius: 1)]
              : null,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Center(
                    child: AutoSizeText(
                      square.text,
                      maxHeight: constraints.maxHeight - 12,
                      maxWidth: constraints.maxWidth - 12,
                      style: TextStyle(
                        fontWeight: square.isFreeSpace || square.isMarked
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: textColor,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
                if (square.isMarked && !square.isFreeSpace)
                  Positioned(
                    top: 3,
                    right: 3,
                    child: Icon(Icons.check_circle, size: 14, color: colorScheme.secondary),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// Inline text auto-sizer — no package needed.
class AutoSizeText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final double maxHeight;
  final double maxWidth;

  const AutoSizeText(
    this.text, {
    super.key,
    this.style,
    required this.maxHeight,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, _) {
        final baseStyle = (style ?? const TextStyle()).copyWith(fontSize: 14);
        double fontSize = 14;

        for (double size = 14; size >= 7; size -= 0.5) {
          final tp = TextPainter(
            text: TextSpan(text: text, style: baseStyle.copyWith(fontSize: size)),
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
          )..layout(maxWidth: maxWidth);

          if (tp.height <= maxHeight) {
            fontSize = size;
            break;
          }
        }

        return Text(
          text,
          textAlign: TextAlign.center,
          style: baseStyle.copyWith(fontSize: fontSize),
        );
      },
    );
  }
}
