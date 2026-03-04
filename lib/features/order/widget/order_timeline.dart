import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/order_model.dart';
import 'order_timeline_item.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderTimeline extends StatelessWidget {
  final OrderModel order;

  const OrderTimeline({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order Timeline', style: AppTextStyles.h4),
        const SizedBox(height: AppSpacing.md),
        OrderTimelineItem(
          title: 'Order Placed',
          time: DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate),
          isCompleted: true,
        ),
        if (order.status != OrderStatus.pending)
          OrderTimelineItem(
            title: 'Order Confirmed',
            time: DateFormat(
              'dd MMM yyyy, hh:mm a',
            ).format(order.orderDate.add(const Duration(minutes: 5))),
            isCompleted: true,
          ),
        if (order.status == OrderStatus.completed)
          OrderTimelineItem(
            title: 'Order Completed',
            time: order.completedDate != null
                ? DateFormat(
                    'dd MMM yyyy, hh:mm a',
                  ).format(order.completedDate!)
                : '-',
            isCompleted: true,
          ),
      ],
    );
  }
}
