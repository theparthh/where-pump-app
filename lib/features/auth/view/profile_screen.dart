import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../widget/profile_header_widget.dart';
import '../widget/profile_menu_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const ProfileHeaderWidget(
                name: 'John Doe',
                email: 'john.doe@example.com',
                phone: '+91 98765 43210',
              ),
              const SizedBox(height: AppSpacing.lg),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.screenPadding),
                child: Column(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.person_outline,
                      title: AppStrings.editProfile,
                      onTap: () {
                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed('/edit-profile');
                      },
                    ),
                    ProfileMenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'Saved Addresses',
                      onTap: () {},
                    ),
                    ProfileMenuItem(
                      icon: Icons.notifications_outlined,
                      title: AppStrings.notifications,
                      onTap: () {},
                    ),
                    ProfileMenuItem(
                      icon: Icons.help_outline,
                      title: AppStrings.helpSupport,
                      onTap: () {},
                    ),
                    ProfileMenuItem(
                      icon: Icons.info_outline,
                      title: AppStrings.aboutUs,
                      onTap: () {},
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    ProfileMenuItem(
                      icon: Icons.logout,
                      title: AppStrings.logout,
                      iconColor: AppColors.error,
                      textColor: AppColors.error,
                      onTap: () {
                        _showLogoutDialog(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.logout, style: AppTextStyles.h4),
        content: Text(
          'Are you sure you want to logout?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              AppStrings.cancel,
              style: AppTextStyles.labelLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: Text(
              AppStrings.logout,
              style: AppTextStyles.labelLarge.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
