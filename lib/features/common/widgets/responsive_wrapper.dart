import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';

/// A wrapper widget that centers content and limits width on large screens
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final EdgeInsetsGeometry? padding;

  const ResponsiveWrapper({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final contentMaxWidth = maxWidth ?? ResponsiveUtils.maxContentWidth(context);

    return Center(
      child: Container(
        width: screenWidth > contentMaxWidth ? contentMaxWidth : screenWidth,
        padding: padding,
        child: child,
      ),
    );
  }
}

/// A responsive padding widget that adjusts padding based on screen size
class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final double? all;
  final double? horizontal;
  final double? vertical;
  final double? left;
  final double? top;
  final double? right;
  final double? bottom;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.all,
    this.horizontal,
    this.vertical,
    this.left,
    this.top,
    this.right,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveUtils.padding(
        context,
        all: all,
        horizontal: horizontal,
        vertical: vertical,
        left: left,
        top: top,
        right: right,
        bottom: bottom,
      ),
      child: child,
    );
  }
}

/// A responsive sized box that adjusts size based on screen size
class ResponsiveSizedBox extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget? child;

  const ResponsiveSizedBox({
    super.key,
    this.width,
    this.height,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width != null ? ResponsiveUtils.spacing(context, width!) : null,
      height: height != null ? ResponsiveUtils.spacing(context, height!) : null,
      child: child,
    );
  }
}
