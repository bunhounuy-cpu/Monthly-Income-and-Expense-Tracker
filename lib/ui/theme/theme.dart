import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF5B4CE6);
  static const Color darkSlate = Color(0xFF0F172A);
  static const Color teal = Color(0xFF0D9488);
  static const Color income = Color(0xFF16A34A);
  static const Color expense = Color(0xFFDC2626);
  static const Color background = Color(0xFFF6F7FB);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE5E7EB);
  static const Color textPrimary = Color(0xFF1A1D26);
  static const Color textSecondary = Color(0xFF6B7280);
}

class AppTexts {
  static const double small = 12;
  static const double body = 15;
  static const double normal = 18;
  static const double large = 24;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      scaffoldBackgroundColor: AppColors.background,
    );
  }
}
