import 'package:flutter/material.dart';
import '../core/utils/responsive.dart';

/// Wraps content in a centered, max-width container for web
/// Mobile: Full width (unchanged)
/// Web: Centered with max width
class ResponsiveCenter extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final EdgeInsets? padding;

  const ResponsiveCenter({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? context.contentMaxWidth,
        ),
        child: padding != null
            ? Padding(padding: padding!, child: child)
            : child,
      ),
    );
  }
}

/// Form wrapper that constrains width on large screens
class ResponsiveForm extends StatelessWidget {
  final Widget child;
  final bool centerOnWeb;

  const ResponsiveForm({
    super.key,
    required this.child,
    this.centerOnWeb = true,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return child;
    }

    if (centerOnWeb) {
      return Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.formMaxWidth),
          child: child,
        ),
      );
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: context.formMaxWidth),
      child: child,
    );
  }
}

/// Adaptive card that adjusts padding and constraints
class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final double? elevation;
  final BorderRadius? borderRadius;

  const ResponsiveCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.elevation,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final responsivePadding = padding ??
        EdgeInsets.all(
          Responsive.valueWhen(
            context: context,
            mobile: 20.0,
            tablet: 28.0,
            desktop: 32.0,
          ),
        );

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.cardMaxWidth(context),
        ),
        child: Card(
          color: color,
          elevation: elevation ?? 0,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(16),
          ),
          child: Padding(
            padding: responsivePadding,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Two-column layout for tablet/desktop, single column for mobile
class ResponsiveTwoColumn extends StatelessWidget {
  final Widget left;
  final Widget right;
  final double spacing;
  final double ratio;

  const ResponsiveTwoColumn({
    super.key,
    required this.left,
    required this.right,
    this.spacing = 24.0,
    this.ratio = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return Column(
        children: [
          left,
          SizedBox(height: spacing),
          right,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: (ratio * 10).round(), child: left),
        SizedBox(width: spacing),
        Expanded(flex: 10, child: right),
      ],
    );
  }
}

/// Grid that adapts columns based on screen size
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final int? mobileColumns;
  final int? tabletColumns;
  final int? desktopColumns;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.mobileColumns,
    this.tabletColumns,
    this.desktopColumns,
  });

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.valueWhen(
      context: context,
      mobile: mobileColumns ?? 1,
      tablet: tabletColumns ?? 2,
      desktop: desktopColumns ?? 3,
    );

    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      children: children.map((child) {
        return SizedBox(
          width: (context.screenWidth - (columns - 1) * spacing - 48) / columns,
          child: child,
        );
      }).toList(),
    );
  }
}
