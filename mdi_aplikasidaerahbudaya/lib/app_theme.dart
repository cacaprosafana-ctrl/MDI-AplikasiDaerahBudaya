import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get theme => ThemeData(
    primarySwatch: Colors.blue,
    useMaterial3: true,
  ); 
} 

class AppColors {
  static const Color primary = Color(0xFF007AFF);
  static const Color primaryDark = Color(0xFF0056B3); // Tambahkan ini
  static const Color secondary = Color(0xFFFF9500);
  static const Color secondaryLight = Color(0xFFFFB347); // Tambahkan ini
  static const Color accent = Color(0xFFFFCC00); // Tambahkan ini
  static const Color background = Color(0xFFF5F5F7); // Tambahkan ini
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color border = Color(0xFFE0E0E0);
  static const Color successGreen = Color(0xFF4CAF50); 
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color backgroundGrey = Color(0xFFE0E0E0);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color errorRed = Color(0xFFE53935);
  static const Color starColor = Color(0xFFFFCC00);
  static const Color textGrey = Color(0xFF757575);
  static const Color primaryOrange = Color(0xFFFF9500);
  static const Color dividerColor = Color(0xFFE0E0E0);
}
