// lib/theme/my_themes.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Two theme classes in one file:
/// - LightTheme.theme -> ThemeData for light mode
/// - DarkTheme.theme  -> ThemeData for dark mode
///
/// Use in MaterialApp:
///   theme: LightTheme.theme,
///   darkTheme: DarkTheme.theme,
///   themeMode: isDark ? ThemeMode.dark : ThemeMode.light
///

class LightTheme {
  static final ThemeData theme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.blue,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue,

      centerTitle: true,
      elevation: 2,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      iconTheme: IconThemeData(color: Colors.white),
    ),

    colorScheme: const ColorScheme.light(
      primary: Colors.blue,
      secondary: Colors.amber,
      surface: Colors.white,
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.poppins(
        color: Colors.black87,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: GoogleFonts.poppins(color: Colors.black87, fontSize: 16),
      bodyMedium: GoogleFonts.poppins(color: Colors.black54, fontSize: 14),
    ),
  );
}

class DarkTheme {
  static final ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.teal,
    scaffoldBackgroundColor: const Color(0xFF0F1114),
    primaryColor: Colors.teal,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0B0F10),
      centerTitle: true,
      elevation: 2,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: const ColorScheme.dark(
      primary: Colors.teal,
      secondary: Colors.deepPurple,
      surface: Color(0xFF0F1114),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF131516),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1A1C1E),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    ),
    textTheme: TextTheme(
      titleLarge: GoogleFonts.squadaOne(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),

      bodyLarge: GoogleFonts.squadaOne(color: Colors.white70, fontSize: 16),
      bodyMedium: GoogleFonts.squadaOne(color: Colors.white60, fontSize: 14),
    ),
  );
}
