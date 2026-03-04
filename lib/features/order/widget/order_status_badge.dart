import 'package:flutter/material.dart';
import '../model/order_model.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig();

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: config.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: config.color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(config.icon, size: 16, color: config.color),
          const SizedBox(width: AppSpacing.sm),
          Text(
            config.label,
            style: AppTextStyles.labelMedium.copyWith(
              color: config.color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig _getStatusConfig() {
    switch (status) {
      case OrderStatus.pending:
        return _StatusConfig(
          label: 'Pending',
          color: AppColors.warning,
          icon: Icons.schedule,
        );
      case OrderStatus.confirmed:
        return _StatusConfig(
          label: 'Confirmed',
          color: AppColors.info,
          icon: Icons.check_circle_outline,
        );
      case OrderStatus.preparing:
        return _StatusConfig(
          label: 'Preparing',
          color: AppColors.accent,
          icon: Icons.hourglass_empty,
        );
      case OrderStatus.ready:
        return _StatusConfig(
          label: 'Ready',
          color: AppColors.success,
          icon: Icons.done_all,
        );
      case OrderStatus.completed:
        return _StatusConfig(
          label: 'Completed',
          color: AppColors.success,
          icon: Icons.check_circle,
        );
      case OrderStatus.cancelled:
        return _StatusConfig(
          label: 'Cancelled',
          color: AppColors.error,
          icon: Icons.cancel,
        );
    }
  }
}

class _StatusConfig {
  final String label;
  final Color color;
  final IconData icon;

  _StatusConfig({required this.label, required this.color, required this.icon});
}
