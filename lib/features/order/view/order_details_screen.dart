import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/order_model.dart';
import '../widget/order_header.dart';
import '../widget/order_info_section.dart';
import '../widget/order_section.dart';
import '../widget/order_info_row.dart';
import '../widget/order_payment_summary.dart';
import '../widget/order_timeline.dart';
import '../../slot/widget/slot_badge.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.orderDetails,
          style: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.share_rounded, color: AppColors.secondary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderHeader(order: order),
            const SizedBox(height: AppSpacing.lg),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.bookedTimeSlot, style: AppTextStyles.h4),
                const SizedBox(height: AppSpacing.md),
                const SlotBadge(
                  startTime: '10:00 AM',
                  endTime: '10:10 AM',
                  pumpNumber: 1,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            OrderInfoSection(
              fuelTypeName: order.fuelTypeName,
              quantity: order.quantity,
              pricePerLiter: order.pricePerLiter,
            ),
            const SizedBox(height: AppSpacing.lg),
            OrderSection(
              title: AppStrings.stationDetailsTitle,
              children: [
                OrderInfoRow(label: AppStrings.stationName, value: order.stationName),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            OrderPaymentSummary(totalAmount: order.totalAmount),
            const SizedBox(height: AppSpacing.lg),
            OrderTimeline(order: order),
          ],
        ),
      ),
    );
  }
}
