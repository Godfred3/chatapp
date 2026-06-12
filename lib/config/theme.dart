import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF075E54),
      onPrimary: Colors.white,
      secondary: Color(0xFF128C7E),
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: Color(0xFF111B21),
      surfaceContainerHighest: Color(0xFFF0F2F5),
      onSurfaceVariant: Color(0xFF667781),
      outline: Color(0xFFE9EDEF),
      outlineVariant: Color(0xFFD1D7DB),
      error: Color(0xFFEA0038),
      onError: Colors.white,
      scrim: Colors.black,
    ),
    scaffoldBackgroundColor: const Color(0xFFF0F2F5),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF075E54),
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF00A884),
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF111B21)),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF667781)),
      labelSmall: TextStyle(fontSize: 12, color: Color(0xFF667781)),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF00A884),
      onPrimary: Color(0xFF111B21),
      secondary: Color(0xFF00A884),
      onSecondary: Colors.white,
      surface: Color(0xFF1F2C33),
      onSurface: Color(0xFFE9EDEF),
      surfaceContainerHighest: Color(0xFF2A373F),
      onSurfaceVariant: Color(0xFF8696A0),
      outline: Color(0xFF2A373F),
      outlineVariant: Color(0xFF3A484F),
      error: Color(0xFFEA0038),
      onError: Colors.white,
      scrim: Colors.black,
    ),
    scaffoldBackgroundColor: const Color(0xFF0B141A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F2C33),
      foregroundColor: Color(0xFFE9EDEF),
      elevation: 0,
      scrolledUnderElevation: 1,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xFFE9EDEF),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF00A884),
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: Color(0xFFE9EDEF)),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF8696A0)),
      labelSmall: TextStyle(fontSize: 12, color: Color(0xFF8696A0)),
    ),
  );
}