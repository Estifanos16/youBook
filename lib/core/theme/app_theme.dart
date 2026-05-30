import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand color constants
  static const Color primaryColor = Color(0xFF4F46E5);      // Indigo (Primary)
  static const Color secondaryColor = Color(0xFF2563EB);    // Sapphire (Secondary)
  static const Color tertiaryColor = Color(0xFF10B981);     // Emerald (Accent/Earning)
  
  // Light Theme Colors
  static const Color lightBg = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  // Dark Theme Colors
  static const Color darkBg = Color(0xFF0F172A);            // Slate 900
  static const Color darkSurface = Color(0xFF1E293B);       // Slate 800
  static const Color darkSurfaceVariant = Color(0xFF334155); // Slate 700
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: tertiaryColor,
        background: lightBg,
        surface: lightSurface,
        onBackground: lightTextPrimary,
        onSurface: lightTextPrimary,
        surfaceVariant: lightSurfaceVariant,
        onSurfaceVariant: lightTextSecondary,
      ),
      scaffoldBackgroundColor: lightBg,
      cardTheme: CardTheme(
        color: lightSurface,
        elevation: 0,
        shape: RoundedCornerShape(12),
        margin: EdgeInsets.zero,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.light().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(textStyle: const TextStyle(color: lightTextPrimary, fontSize: 16)),
        bodyMedium: GoogleFonts.inter(textStyle: const TextStyle(color: lightTextSecondary, fontSize: 14)),
        labelLarge: GoogleFonts.inter(textStyle: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBg,
        elevation: 0,
        iconTheme: IconThemeData(color: lightTextPrimary),
        titleTextStyle: TextStyle(color: lightTextPrimary, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: lightSurface,
        indicatorColor: primaryColor.withOpacity(0.12),
        labelTextStyle: MaterialStateProperty.all(
          GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: tertiaryColor,
        background: darkBg,
        surface: darkSurface,
        onBackground: darkTextPrimary,
        onSurface: darkTextPrimary,
        surfaceVariant: darkSurfaceVariant,
        onSurfaceVariant: darkTextSecondary,
      ),
      scaffoldBackgroundColor: darkBg,
      cardTheme: CardTheme(
        color: darkSurface,
        elevation: 0,
        shape: RoundedCornerShape(12),
        margin: EdgeInsets.zero,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
        bodyLarge: GoogleFonts.inter(textStyle: const TextStyle(color: darkTextPrimary, fontSize: 16)),
        bodyMedium: GoogleFonts.inter(textStyle: const TextStyle(color: darkTextSecondary, fontSize: 14)),
        labelLarge: GoogleFonts.inter(textStyle: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBg,
        elevation: 0,
        iconTheme: IconThemeData(color: darkTextPrimary),
        titleTextStyle: TextStyle(color: darkTextPrimary, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: darkSurface,
        indicatorColor: primaryColor.withOpacity(0.15),
        labelTextStyle: MaterialStateProperty.all(
          GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: darkTextPrimary),
        ),
      ),
    );
  }

  static RoundedRectangleBorder RoundedCornerShape(double radius) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
    );
  }
}
