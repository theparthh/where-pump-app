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
    final bool isCancelled = order.status == OrderStatus.cancelled;
    final bool isDelivered = order.status == OrderStatus.delivered;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order Timeline', style: AppTextStyles.h4),
        const SizedBox(height: AppSpacing.md),
        OrderTimelineItem(
          title: 'Order Placed',
          time: DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate),
          isCompleted: true,
          isLast: order.status == OrderStatus.pending,
        ),
        if (order.status == OrderStatus.accepted || order.status == OrderStatus.delivered)
          OrderTimelineItem(
            title: 'Order Accepted',
            time: DateFormat(
              'dd MMM yyyy, hh:mm a',
            ).format(order.orderDate.add(const Duration(minutes: 5))),
            isCompleted: true,
            isLast: order.status == OrderStatus.accepted,
          ),
        if (order.status == OrderStatus.delivered)
          OrderTimelineItem(
            title: 'Order Delivered',
            time: order.completedDate != null
                ? DateFormat(
                    'dd MMM yyyy, hh:mm a',
                  ).format(order.completedDate!)
                : '-',
            isCompleted: true,
            isLast: true,
          ),
        if (order.status == OrderStatus.cancelled)
          OrderTimelineItem(
            title: 'Order Cancelled',
            time: DateFormat(
              'dd MMM yyyy, hh:mm a',
            ).format(order.orderDate.add(const Duration(minutes: 2))),
            isCompleted: true,
            isLast: true,
          ),
      ],
    );
  }
}
