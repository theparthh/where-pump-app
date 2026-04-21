import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OnboardingPageWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const OnboardingPageWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final containerSize = context.responsive(
      mobile: 120.0,
      tablet: 150.0,
      desktop: 180.0,
    );
    final iconSize = context.responsive(
      mobile: 60.0,
      tablet: 75.0,
      desktop: 90.0,
    );

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: context.responsive(
            mobile: double.infinity,
            tablet: 600.0,
            desktop: 700.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.responsiveScreenPadding(context)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: containerSize,
                height: containerSize,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: iconSize, color: AppColors.primary),
              ),
              SizedBox(height: AppSpacing.responsiveXxl(context)),
              Text(
                title,
                style: AppTextStyles.h2Responsive(context),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.responsiveMd(context)),
              Text(
                description,
                style: AppTextStyles.bodyLargeResponsive(context).copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
