import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class STextTheme {
  STextTheme._();

  static TextTheme sTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      displayLarge: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 32,
        fontWeight: FontWeight.w700,
      ),
      displayMedium: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
      headlineMedium: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 18,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      titleSmall: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      labelLarge: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      labelMedium: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: GoogleFonts.baloo2(
        letterSpacing: 0,
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
