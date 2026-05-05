import 'package:flutter/material.dart';
import '../screens/bingo_screen.dart';

class BingoExeApp extends StatelessWidget {
  const BingoExeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bingo.exe',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const BingoScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final seed = const Color(0xFF6750A4);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: brightness,
        // Give it a slightly retro purple/teal vibe
        secondary: isDark ? const Color(0xFF4DD0E1) : const Color(0xFF00838F),
        tertiary: isDark ? const Color(0xFFFFB74D) : const Color(0xFFF57C00),
      ),
      fontFamily: 'sans-serif',
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
