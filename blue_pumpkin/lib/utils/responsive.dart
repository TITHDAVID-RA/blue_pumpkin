import 'package:flutter/material.dart';

enum DeviceType { mobile, tablet, desktop }

extension ResponsiveExtension on BuildContext {
  //Breakpoints
  static const double _mobile = 600;
  static const double _tablet = 1200;

  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  //Detect Device Type
  bool get isMobile => screenWidth < _mobile;
  bool get isTablet => screenWidth >= _mobile && screenWidth < _tablet;
  bool get isDesktop => screenWidth >= _tablet;

  DeviceType get deviceType {
    if (screenWidth < _mobile) return DeviceType.mobile;
    if (screenWidth < _tablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  T responsive<T>({required T mobile, T? tablet, T? desktop}) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }

  EdgeInsets get padding => responsive(
    mobile: const EdgeInsets.all(16),
    tablet: EdgeInsets.all(32),
    desktop: EdgeInsets.all(60),
  );

  double fontSize(
    double mobileSize, {
    double? tabletSize,
    double? desktopSize,
  }) {
    return responsive(
      mobile: mobileSize,
      tablet: tabletSize,
      desktop: desktopSize,
    ).toDouble();
  }

  double width(
    double mobileWidth, {
    double? tabletWidth,
    double? desktopWidth,
  }) {
    return responsive(
      mobile: mobileWidth,
      tablet: tabletWidth,
      desktop: desktopWidth,
    ).toDouble();
  }

  double height(
    double mobileHeight, {
    double? tabletHeight,
    double? desktopHeight,
  }) {
    return responsive(
      mobile: mobileHeight,
      tablet: tabletHeight,
      desktop: desktopHeight,
    ).toDouble();
  }
}
