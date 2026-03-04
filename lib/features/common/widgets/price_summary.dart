import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import 'price_row.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class PriceSummary extends StatelessWidget {
  final double pricePerLiter;
  final String quantity;
  final double totalAmount;

  const PriceSummary({
    super.key,
    required this.pricePerLiter,
    required this.quantity,
    required this.totalAmount,
  });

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
        children: [
          PriceRow(
            label: AppStrings.pricePerLiter,
            value: '${AppStrings.rupeeSymbol}${pricePerLiter.toStringAsFixed(2)}',
          ),
          const SizedBox(height: AppSpacing.sm),
          PriceRow(label: 'Quantity', value: '$quantity ${AppStrings.liters}'),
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
