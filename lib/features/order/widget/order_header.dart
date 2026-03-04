import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_strings.dart';
import '../model/order_model.dart';
import 'order_status_badge.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderHeader extends StatelessWidget {
  final OrderModel order;

  const OrderHeader({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${AppStrings.order} #${order.id}', style: AppTextStyles.h3),
              OrderStatusBadge(status: order.status),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Placed on ${DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate)}',
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
