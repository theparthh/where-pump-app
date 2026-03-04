import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../common/widgets/price_row.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderPaymentSummary extends StatelessWidget {
  final double totalAmount;

  const OrderPaymentSummary({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.paymentSummary, style: AppTextStyles.h4),
          const SizedBox(height: AppSpacing.md),
          PriceRow(
            label: 'Subtotal',
            value: '${AppStrings.rupeeSymbol}${totalAmount.toStringAsFixed(2)}',
          ),
          const SizedBox(height: AppSpacing.sm),
          const PriceRow(label: 'Delivery Charges', value: '${AppStrings.rupeeSymbol}0.00'),
          const Divider(height: AppSpacing.lg),
          PriceRow(
            label: AppStrings.totalAmount,
            value: '${AppStrings.rupeeSymbol}${totalAmount.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}
