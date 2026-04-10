import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../controller/order_controller.dart';
import '../model/order_model.dart';
import '../state/order_state.dart';
import '../widget/order_card.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderHistoryScreen extends ConsumerStatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  ConsumerState<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends ConsumerState<OrderHistoryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orderListControllerProvider.notifier).loadOrders(refresh: true);
    });
  }

  Future<void> _cancelOrder(String orderId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Order'),
        content: const Text('Are you sure you want to cancel this order?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('No')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Yes',
                  style: TextStyle(color: AppColors.error))),
        ],
      ),
    );
    if (confirmed == true) {
      await ref
          .read(orderListControllerProvider.notifier)
          .cancelOrder(orderId);
      final state = ref.read(orderListControllerProvider);
      if (state.isFailure) {
        Fluttertoast.showToast(
          msg: state.errorMessage ?? 'Failed to cancel order',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      } else {
        Fluttertoast.showToast(msg: 'Order cancelled successfully');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderState = ref.watch(orderListControllerProvider);

    ref.listen<OrderListState>(orderListControllerProvider, (_, next) {
      if (next.isFailure && next.errorMessage != null) {
        Fluttertoast.showToast(
          msg: next.errorMessage!,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Text(AppStrings.myOrders, style: AppTextStyles.h2),
            ),
            Expanded(
              child: orderState.isLoading && orderState.orders.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : orderState.orders.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.receipt_long,
                                  size: 64, color: AppColors.textTertiary),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                AppStrings.noOrdersYet,
                                style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.textSecondary),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              TextButton.icon(
                                onPressed: () => ref
                                    .read(orderListControllerProvider.notifier)
                                    .loadOrders(refresh: true),
                                icon: const Icon(Icons.refresh),
                                label: const Text('Retry'),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: () => ref
                              .read(orderListControllerProvider.notifier)
                              .loadOrders(refresh: true),
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.screenPadding),
                            itemCount: orderState.orders.length,
                            itemBuilder: (context, index) {
                              final order = orderState.orders[index];
                              return OrderCard(
                                order: order,
                                onTap: () async {
                                  await Navigator.of(context, rootNavigator: true)
                                      .pushNamed('/order-details',
                                          arguments: order);
                                  // Refresh orders when coming back
                                  if (mounted) {
                                    ref
                                        .read(orderListControllerProvider.notifier)
                                        .loadOrders(refresh: true);
                                  }
                                },
                                onCancel: order.status == OrderStatus.pending
                                    ? () => _cancelOrder(order.id)
                                    : null,
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
