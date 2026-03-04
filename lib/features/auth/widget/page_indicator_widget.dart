import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';

class PageIndicatorWidget extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const PageIndicatorWidget({
    super.key,
    required this.currentPage,
    required this.pageCount,
  });

  @override
  Widget build(BuildContext context) {
    final activeWidth = context.responsive(mobile: 24.0, tablet: 32.0, desktop: 40.0);
    final inactiveWidth = context.responsive(mobile: 8.0, tablet: 10.0, desktop: 12.0);
    final height = context.responsive(mobile: 8.0, tablet: 10.0, desktop: 12.0);
    final spacing = context.responsiveSpacing(4);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.responsiveMd(context)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          pageCount,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            margin: EdgeInsets.symmetric(horizontal: spacing),
            width: currentPage == index ? activeWidth : inactiveWidth,
            height: height,
            decoration: BoxDecoration(
              color: currentPage == index ? AppColors.primary : AppColors.border,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
          ),
        ),
      ),
    );
  }
}
