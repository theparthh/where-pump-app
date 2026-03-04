import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import '../../../core/utils/responsive_utils.dart';

class AppTextStyles {
  static TextStyle get _baseStyle => GoogleFonts.poppins();

  // Responsive Headings (use with context)
  static TextStyle h1Responsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(32),
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle h2Responsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(24),
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static TextStyle h3Responsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(20),
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle h4Responsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(18),
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // Responsive Body text (use with context)
  static TextStyle bodyLargeResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(16),
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMediumResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(14),
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodySmallResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(12),
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  // Responsive Labels (use with context)
  static TextStyle labelLargeResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(14),
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle labelMediumResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(12),
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static TextStyle labelSmallResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(10),
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  // Responsive Button text (use with context)
  static TextStyle buttonResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(16),
    fontWeight: FontWeight.w600,
    color: AppColors.surface,
    height: 1.2,
  );

  static TextStyle buttonSmallResponsive(BuildContext context) => _baseStyle.copyWith(
    fontSize: context.responsiveFontSize(14),
    fontWeight: FontWeight.w600,
    color: AppColors.surface,
    height: 1.2,
  );

  // Static styles for backward compatibility
  static TextStyle get h1 => _baseStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.2,
  );

  static TextStyle get h2 => _baseStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static TextStyle get h3 => _baseStyle.copyWith(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle get h4 => _baseStyle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle get bodyLarge => _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle get bodyMedium => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle get bodySmall => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  static TextStyle get labelLarge => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static TextStyle get labelMedium => _baseStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  static TextStyle get labelSmall => _baseStyle.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  static TextStyle get button => _baseStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.surface,
    height: 1.2,
  );

  static TextStyle get buttonSmall => _baseStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.surface,
    height: 1.2,
  );
}
