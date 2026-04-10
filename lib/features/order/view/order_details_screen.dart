import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/services/invoice_generator.dart';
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
import '../../station/controller/station_controller.dart';
import '../../station/model/station_model.dart';
import '../controller/order_controller.dart';

class OrderDetailsScreen extends ConsumerStatefulWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  ConsumerState<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends ConsumerState<OrderDetailsScreen> {
  late OrderModel _currentOrder;
  bool _isLoading = false;
  bool _isGeneratingInvoice = false;

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    _fetchLatestOrderData();
  }

  Future<void> _fetchLatestOrderData() async {
    setState(() => _isLoading = true);
    
    try {
      final orderRepo = ref.read(orderRepoProvider);
      final result = await orderRepo.getOrderById(_currentOrder.id);
      
      result.fold(
        (error) {
          // Keep using the existing order data if fetch fails
          if (mounted) {
            setState(() => _isLoading = false);
          }
        },
        (orderApi) {
          if (mounted) {
            setState(() {
              _currentOrder = OrderModel.fromApi(orderApi);
              _isLoading = false;
            });
          }
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _shareInvoice() async {
    if (_isGeneratingInvoice) return;

    setState(() => _isGeneratingInvoice = true);

    try {
      // Show loading toast
      Fluttertoast.showToast(
        msg: 'Generating invoice...',
        backgroundColor: AppColors.info,
        textColor: Colors.white,
      );

      // Generate PDF invoice
      final pdfFile = await InvoiceGenerator.generateInvoice(_currentOrder);

      // Share the PDF
      await Share.shareXFiles(
        [XFile(pdfFile.path)],
        subject: 'Invoice - ${_currentOrder.id}',
        text: 'Invoice for order ${_currentOrder.id} from ${_currentOrder.stationName}',
      );

      if (mounted) {
        setState(() => _isGeneratingInvoice = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isGeneratingInvoice = false);
        
        Fluttertoast.showToast(
          msg: 'Failed to generate invoice: ${e.toString()}',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    }
  }

  String _formatSlotTime(String time24) {
    try {
      // Parse HH:mm or HH:mm:ss format
      final parts = time24.split(':');
      if (parts.isEmpty) return time24;

      int hour = int.tryParse(parts[0]) ?? 0;
      int minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      final displayMinute = minute.toString().padLeft(2, '0');

      return '$displayHour:$displayMinute $period';
    } catch (e) {
      return time24;
    }
  }

  Future<void> _viewStationDetails(BuildContext context) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      // Fetch station details
      final stationRepo = ref.read(stationRepoProvider);
      final result = await stationRepo.getStationById(_currentOrder.stationId);

      // Close loading dialog
      if (context.mounted) Navigator.pop(context);

      result.fold(
        (error) {
          // Show error
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message.isNotEmpty 
                    ? error.message 
                    : 'Failed to load station details'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        (stationApi) {
          // Convert to StationModel and navigate to details
          final station = StationModel.fromApi(stationApi);
          if (context.mounted) {
            Navigator.pushNamed(
              context,
              '/station-details',
              arguments: station,
            );
          }
        },
      );
    } catch (e) {
      // Close loading dialog
      if (context.mounted) Navigator.pop(context);
      
      // Show error
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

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
            icon: Icon(Icons.refresh_rounded, color: AppColors.secondary),
            onPressed: _isLoading ? null : _fetchLatestOrderData,
          ),
          IconButton(
            icon: _isGeneratingInvoice
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
                    ),
                  )
                : Icon(Icons.share_rounded, color: AppColors.secondary),
            onPressed: _isGeneratingInvoice ? null : _shareInvoice,
          ),
        ],
      ),
      body: _isLoading && _currentOrder.id == widget.order.id
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OrderHeader(order: _currentOrder),
                  const SizedBox(height: AppSpacing.lg),
                  if (_currentOrder.slotTime != null) ...[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppStrings.bookedTimeSlot, style: AppTextStyles.h4),
                        const SizedBox(height: AppSpacing.md),
                        SlotBadge(
                          startTime: _formatSlotTime(_currentOrder.slotTime!),
                          endTime: '',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  OrderInfoSection(
                    fuelTypeName: _currentOrder.fuelTypeName,
                    quantity: _currentOrder.quantity,
                    pricePerLiter: _currentOrder.pricePerLiter,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  OrderSection(
                    title: AppStrings.stationDetailsTitle,
                    children: [
                      OrderInfoRow(
                        label: AppStrings.stationName, 
                        value: _currentOrder.stationName.isNotEmpty ? _currentOrder.stationName : 'Not Available',
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _viewStationDetails(context),
                          icon: const Icon(Icons.info_outline, size: 18),
                          label: const Text('View Full Station Details'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(color: AppColors.primary),
                            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  OrderPaymentSummary(totalAmount: _currentOrder.totalAmount),
                  const SizedBox(height: AppSpacing.lg),
                  OrderTimeline(order: _currentOrder),
                ],
              ),
            ),
    );
  }
}
