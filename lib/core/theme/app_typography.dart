import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  static TextTheme get textTheme {
    return TextTheme(
      // Display (Hind Siliguri / Manrope): Large, bold, tracking-tight
      displayLarge: GoogleFonts.hindSiliguri(
        fontSize: 32, // Based on Hero H2
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.hindSiliguri(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      ),
      // Headline (Hind Siliguri): Section titles
      headlineMedium: GoogleFonts.hindSiliguri(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.onSurface,
      ),
      headlineSmall: GoogleFonts.hindSiliguri(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.onSurface,
      ),
      // Body (Hind Siliguri / Public Sans): General text
      bodyLarge: GoogleFonts.hindSiliguri(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.hindSiliguri(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceVariant,
      ),
      // Labels (Hind Siliguri / Public Sans): Uppercase tracking-wide
      labelLarge: GoogleFonts.hindSiliguri(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.onSurface,
        letterSpacing: 0.5,
      ),
      labelMedium: GoogleFonts.hindSiliguri(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceVariant,
        letterSpacing: 0.8,
      ),
      labelSmall: GoogleFonts.hindSiliguri(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: AppColors.onSurfaceVariant,
        letterSpacing: 1.0,
      ),
    );
  }
}
