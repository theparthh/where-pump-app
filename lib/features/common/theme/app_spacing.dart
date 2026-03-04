import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';

class AppSpacing {
  // Base spacing values
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Specific spacing
  static const double cardPadding = 16.0;
  static const double screenPadding = 20.0;
  static const double buttonHeight = 56.0;
  static const double inputHeight = 56.0;

  // Border radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 999.0;

  // Responsive spacing methods
  static double responsiveXs(BuildContext context) => ResponsiveUtils.spacing(context, xs);
  static double responsiveSm(BuildContext context) => ResponsiveUtils.spacing(context, sm);
  static double responsiveMd(BuildContext context) => ResponsiveUtils.spacing(context, md);
  static double responsiveLg(BuildContext context) => ResponsiveUtils.spacing(context, lg);
  static double responsiveXl(BuildContext context) => ResponsiveUtils.spacing(context, xl);
  static double responsiveXxl(BuildContext context) => ResponsiveUtils.spacing(context, xxl);
  
  static double responsiveCardPadding(BuildContext context) => ResponsiveUtils.spacing(context, cardPadding);
  static double responsiveScreenPadding(BuildContext context) => ResponsiveUtils.spacing(context, screenPadding);
  static double responsiveButtonHeight(BuildContext context) => ResponsiveUtils.spacing(context, buttonHeight);
  static double responsiveInputHeight(BuildContext context) => ResponsiveUtils.spacing(context, inputHeight);
}
