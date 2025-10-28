import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color royalBlue = Color(0xFF2563EB);
  static const Color purpleStart = Color(0xFF7C3AED);
  static const Color purpleEnd = Color(0xFF4F46E5);

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: royalBlue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: TextTheme(
      headlineSmall: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: GoogleFonts.poppins(fontSize: 14),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      iconTheme: IconThemeData(color: Colors.black),
    ),
    cardTheme: CardThemeData(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData.dark().copyWith(
    primaryColor: royalBlue,
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    textTheme: TextTheme(
      headlineSmall: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyMedium: GoogleFonts.poppins(fontSize: 14, color: Colors.white70),
    ),
  );
}
