import 'package:flutter/material.dart';

/// Centralized color constants for the entire application
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary Theme Colors
  static const Color primary = Color(0xFF381932); // Deep Purple
  static const Color primaryLight = Color(0xFF4D2645);
  static const Color primaryDark = Color(0xFF2A1225);

  // Secondary Theme Colors
  static const Color secondary = Color(0xFFFFF3E6); // Cream
  static const Color secondaryLight = Color(0xFFFFF8F0);
  static const Color secondaryDark = Color(0xFFFFEDD6);

  // Card Colors
  static const Color cardBackground = Color(0xFFFFFFFF); // Pure White
  static const Color cardShadow = Color(0x0D000000); // rgba(0,0,0,0.05)
  static const Color cardBorder = Color(0xFFEDEDED);
  static const Color cardDivider = Color(0xFFEDEDED);

  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF828282);
  static const Color textTertiary = Color(0xFF9B8A94);
  static const Color textOnPrimary = Color(0xFFFFF3E6);
  static const Color textOnSecondary = Color(0xFF381932);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Rating Badge Colors (Premium Yellow)
  static const Color ratingBackground = Color(0xFFFFF7DE);
  static const Color ratingText = Color(0xFFB88700);
  static const Color ratingIcon = Color(0xFFF2C94C);
  static const Color ratingBorder = Color(0xFFFFE8A3);

  // Status Colors
  static const Color success = Color(0xFF27AE60);
  static const Color successLight = Color(0xFF10B981);
  static const Color warning = Color(0xFFF39C12);
  static const Color warningLight = Color(0xFFFBBF24);
  static const Color error = Color(0xFFE74C3C);
  static const Color errorLight = Color(0xFFEF4444);
  static const Color info = Color(0xFF381932);

  // Brand Colors
  static const Color brandNayara = Color(0xFFEB5757);
  static const Color brandShell = Color(0xFFF59E0B);
  static const Color brandHP = Color(0xFF381932);
  static const Color brandIndian = Color(0xFFEB5757);
  static const Color brandReliance = Color(0xFF8B5CF6);

  // Fuel Type Colors
  static const Color fuelPetrol = Color(0xFF381932);
  static const Color fuelDiesel = Color(0xFF381932);
  static const Color fuelEV = Color(0xFF27AE60);
  static const Color fuelPowerPetrol = Color(0xFFF59E0B);

  // UI Element Colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFFFF8F0);
  static const Color background = Color(0xFFFFF3E6);
  static const Color border = Color(0xFFFFEDD6);
  static const Color divider = Color(0xFFECF0F1);
  static const Color shadow = Color(0x1A381932);

  // Accent Colors
  static const Color accent = Color(0xFF381932);
  static const Color accentLight = Color(0xFF4D2645);

  // Transparent
  static const Color transparent = Colors.transparent;
}
