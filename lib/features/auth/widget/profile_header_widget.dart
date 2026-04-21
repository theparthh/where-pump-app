import 'package:flutter/material.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String? profileImage;

  const ProfileHeaderWidget({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
    this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.secondary,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: profileImage != null
                ? ClipOval(
                    child: Image.network(
                      profileImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          size: 40,
                          color: AppColors.primary,
                        );
                      },
                    ),
                  )
                : const Icon(Icons.person, size: 40, color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(name, style: AppTextStyles.h3),
          const SizedBox(height: 4),
          Text(
            email,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(phone, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}
