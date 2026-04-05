// lib/core/widgets/responsive_builder.dart
// LayoutBuilder wrapper that exposes isMobile, isTablet, isDesktop booleans

import 'package:flutter/material.dart';
import '../constants/dimensions.dart';

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  final Widget Function(
    BuildContext context,
    bool isMobile,
    bool isTablet,
    bool isDesktop,
  ) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = width < AppDimensions.mobileBreakpoint;
        final isTablet = width >= AppDimensions.mobileBreakpoint &&
            width < AppDimensions.tabletBreakpoint;
        final isDesktop = width >= AppDimensions.tabletBreakpoint;
        return builder(context, isMobile, isTablet, isDesktop);
      },
    );
  }
}

/// Quick helpers — call from any widget
extension ContextResponsive on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  bool get isMobile => screenWidth < AppDimensions.mobileBreakpoint;
  bool get isTablet =>
      screenWidth >= AppDimensions.mobileBreakpoint &&
      screenWidth < AppDimensions.tabletBreakpoint;
  bool get isDesktop => screenWidth >= AppDimensions.tabletBreakpoint;

  double get horizontalPadding {
    if (isMobile) return 20;
    if (isTablet) return 40;
    return 80;
  }

  double get sectionPadding {
    if (isMobile) return AppDimensions.sectionPaddingMobile;
    return AppDimensions.sectionPaddingDesktop;
  }
}
