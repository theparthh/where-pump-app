import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/widgets/custom_button.dart';
import '../model/order_model.dart';
import '../controller/order_controller.dart';

class OrderSuccessScreen extends ConsumerWidget {
  final OrderModel? order;

  const OrderSuccessScreen({super.key, this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.xxl),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 80,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'Order Placed Successfully!',
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Your fuel order has been placed successfully. You can track your order status in the Orders section.',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              if (order != null) ...[
                const SizedBox(height: AppSpacing.xxl),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow('Order ID', '#${order!.id}'),
                      const Divider(height: AppSpacing.lg),
                      _buildDetailRow('Status', order!.statusText, 
                        valueColor: _getStatusColor(order!.status)),
                      const Divider(height: AppSpacing.lg),
                      _buildDetailRow('Fuel Type', order!.fuelTypeName),
                      const Divider(height: AppSpacing.lg),
                      _buildDetailRow('Quantity', '${order!.quantity.toStringAsFixed(order!.quantity.truncateToDouble() == order!.quantity ? 0 : 2)} L'),
                      const Divider(height: AppSpacing.lg),
                      _buildDetailRow('Total Amount', '₹${order!.totalAmount.toStringAsFixed(2)}',
                        valueColor: AppColors.primary,
                        valueBold: true),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xxl),
              CustomButton(
                text: 'View Orders',
                onPressed: () {
                  // Invalidate orders list to refresh
                  ref.invalidate(orderListControllerProvider);
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/home',
                    (route) => false,
                  );
                  // Navigate to orders tab if needed
                },
              ),
              const SizedBox(height: AppSpacing.md),
              CustomButton(
                text: 'Back to Home',
                variant: ButtonVariant.outline,
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/home',
                    (route) => false,
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor, bool valueBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            color: valueColor ?? AppColors.textPrimary,
            fontWeight: valueBold ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.warning;
      case OrderStatus.accepted:
        return AppColors.info;
      case OrderStatus.delivered:
        return AppColors.success;
      case OrderStatus.cancelled:
        return AppColors.error;
    }
  }
}
