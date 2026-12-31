import 'package:flutter/material.dart';

/// Professional legal navy/slate theme with teal/gold accents
/// and green/orange/red status colors for PolicyVA.
class AppColors {
  AppColors._();

  // Primary Legal Navy & Slate
  static const Color navyDark = Color(0xFF0F172A);
  static const Color navy = Color(0xFF1E293B);
  static const Color slateDark = Color(0xFF334155);
  static const Color slate = Color(0xFF475569);
  static const Color slateLight = Color(0xFF94A3B8);
  static const Color surfaceLight = Color(0xFFF8FAFC);
  static const Color cardBorder = Color(0xFFE2E8F0);

  // Accents: Teal & Gold
  static const Color teal = Color(0xFF0D9488);
  static const Color tealLight = Color(0xFF14B8A6);
  static const Color gold = Color(0xFFD97706);
  static const Color goldLight = Color(0xFFF59E0B);

  // Status Colors: Green, Orange, Red
  static const Color statusGreen = Color(0xFF16A34A);
  static const Color statusOrange = Color(0xFFEA580C);
  static const Color statusRed = Color(0xFFDC2626);
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.navy,
      primary: AppColors.navy,
      secondary: AppColors.teal,
      tertiary: AppColors.gold,
      surface: AppColors.surfaceLight,
      error: AppColors.statusRed,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.surfaceLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navyDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.cardBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfaceLight,
        selectedColor: AppColors.teal.withValues(alpha: 0.15),
        side: const BorderSide(color: AppColors.cardBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
