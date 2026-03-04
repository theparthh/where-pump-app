import 'package:flutter/material.dart';

/// Responsive utility class for handling different screen sizes
class ResponsiveUtils {
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  /// Get screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Check if device is mobile
  static bool isMobile(BuildContext context) {
    return screenWidth(context) < mobileBreakpoint;
  }

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= desktopBreakpoint;
  }

  /// Get responsive value based on screen size
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    }
    if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  /// Get responsive font size
  static double fontSize(BuildContext context, double size) {
    final width = screenWidth(context);
    if (width < mobileBreakpoint) {
      return size;
    } else if (width < tabletBreakpoint) {
      return size * 1.1;
    } else {
      return size * 1.2;
    }
  }

  /// Get responsive spacing
  static double spacing(BuildContext context, double space) {
    final width = screenWidth(context);
    if (width < mobileBreakpoint) {
      return space;
    } else if (width < tabletBreakpoint) {
      return space * 1.2;
    } else {
      return space * 1.4;
    }
  }

  /// Get responsive padding
  static EdgeInsets padding(
    BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? left,
    double? top,
    double? right,
    double? bottom,
  }) {
    if (all != null) {
      return EdgeInsets.all(spacing(context, all));
    }
    return EdgeInsets.only(
      left: spacing(context, left ?? horizontal ?? 0),
      top: spacing(context, top ?? vertical ?? 0),
      right: spacing(context, right ?? horizontal ?? 0),
      bottom: spacing(context, bottom ?? vertical ?? 0),
    );
  }

  /// Get max content width for large screens
  static double maxContentWidth(BuildContext context) {
    return responsive(
      context,
      mobile: screenWidth(context),
      tablet: 700,
      desktop: 1200,
    );
  }

  /// Get responsive grid columns
  static int gridColumns(BuildContext context) {
    return responsive(
      context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );
  }
}

/// Extension on BuildContext for easier access
extension ResponsiveExtension on BuildContext {
  bool get isMobile => ResponsiveUtils.isMobile(this);
  bool get isTablet => ResponsiveUtils.isTablet(this);
  bool get isDesktop => ResponsiveUtils.isDesktop(this);
  
  double get screenWidth => ResponsiveUtils.screenWidth(this);
  double get screenHeight => ResponsiveUtils.screenHeight(this);
  
  double responsiveFontSize(double size) => ResponsiveUtils.fontSize(this, size);
  double responsiveSpacing(double space) => ResponsiveUtils.spacing(this, space);
  
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) =>
      ResponsiveUtils.responsive(
        this,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      );
}
