import 'package:flutter/material.dart';

/// Responsive breakpoints and utilities for adaptive layouts
class Responsive {
  // Breakpoints
  static const double mobileBreakpoint = 650;
  static const double tabletBreakpoint = 1100;
  static const double desktopBreakpoint = 1400;

  // Device type checks
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= mobileBreakpoint &&
      MediaQuery.of(context).size.width < tabletBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  static bool isLargeDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= desktopBreakpoint;

  // Screen width
  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Responsive values based on screen size
  static T valueWhen<T>({
    required BuildContext context,
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  // Responsive padding
  static EdgeInsets pagePadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: valueWhen(
        context: context,
        mobile: 24.0,
        tablet: 48.0,
        desktop: 64.0,
      ),
      vertical: valueWhen(
        context: context,
        mobile: 16.0,
        tablet: 24.0,
        desktop: 32.0,
      ),
    );
  }

  // Content max width for web
  static double contentMaxWidth(BuildContext context) {
    return valueWhen(
      context: context,
      mobile: double.infinity,
      tablet: 700,
      desktop: 1200,
    );
  }

  // Form max width
  static double formMaxWidth(BuildContext context) {
    return valueWhen(
      context: context,
      mobile: double.infinity,
      tablet: 500,
      desktop: 550,
    );
  }

  // Card max width
  static double cardMaxWidth(BuildContext context) {
    return valueWhen(
      context: context,
      mobile: double.infinity,
      tablet: 600,
      desktop: 700,
    );
  }

  // Grid columns
  static int gridColumns(BuildContext context) {
    return valueWhen(
      context: context,
      mobile: 1,
      tablet: 2,
      desktop: 3,
    );
  }

  // Responsive font size
  static double fontSize(BuildContext context, double baseMobile) {
    return valueWhen(
      context: context,
      mobile: baseMobile,
      tablet: baseMobile * 1.1,
      desktop: baseMobile * 1.15,
    );
  }
}

/// Extension on BuildContext for easier access
extension ResponsiveExtension on BuildContext {
  bool get isMobile => Responsive.isMobile(this);
  bool get isTablet => Responsive.isTablet(this);
  bool get isDesktop => Responsive.isDesktop(this);
  
  double get screenWidth => Responsive.width(this);
  double get screenHeight => Responsive.height(this);
  
  EdgeInsets get pagePadding => Responsive.pagePadding(this);
  double get contentMaxWidth => Responsive.contentMaxWidth(this);
  double get formMaxWidth => Responsive.formMaxWidth(this);
}
