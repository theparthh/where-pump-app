import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../station/model/station_model.dart';
import '../model/slot_model.dart';
import '../widget/order_station_info.dart';
import '../widget/order_slot_info.dart';
import '../../common/widgets/fuel_type_selector.dart';
import '../../common/widgets/price_summary.dart';
import '../../common/widgets/bottom_action_bar.dart';
import '../../common/widgets/quantity_stepper.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../order/controller/order_controller.dart';
import '../../order/state/order_state.dart';

class OrderSummaryScreen extends ConsumerStatefulWidget {
  final StationModel station;
  final SlotModel slot;
  final String? date;

  const OrderSummaryScreen({
    super.key,
    required this.station,
    required this.slot,
    this.date,
  });

  @override
  ConsumerState<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends ConsumerState<OrderSummaryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController(text: '20');
  FuelType? _selectedFuelType;
  double _pricePerLiter = 96.50;

  @override
  void initState() {
    super.initState();
    if (widget.station.fuelTypes.isNotEmpty) {
      _selectedFuelType = widget.station.fuelTypes.first;
      _updatePrice();
    }
    // Listen to quantity changes
    _quantityController.addListener(() {
      setState(() {}); // Rebuild to update total amount
    });
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  void _updatePrice() {
    setState(() {
      switch (_selectedFuelType) {
        case FuelType.petrol:
          _pricePerLiter = 96.50;
          break;
        case FuelType.diesel:
          _pricePerLiter = 89.20;
          break;
        case FuelType.ev:
          _pricePerLiter = 12.00;
          break;
        case FuelType.powerPetrol:
          _pricePerLiter = 105.00;
          break;
        case FuelType.cng:
          _pricePerLiter = 75.00;
          break;
        default:
          _pricePerLiter = 0;
      }
    });
  }

  double get _totalAmount {
    final quantity = double.tryParse(_quantityController.text) ?? 0;
    return quantity * _pricePerLiter;
  }

  String _fuelTypeApiString(FuelType type) {
    switch (type) {
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.cng:
        return 'CNG';
      case FuelType.powerPetrol:
        return 'Power';
      case FuelType.ev:
        return 'Power';
    }
  }

  void _handleConfirmBooking() {
    if (_formKey.currentState!.validate() && _selectedFuelType != null) {
      // Show confirmation dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Confirm Booking'),
          content: Text(
            'Are you sure you want to book ${_quantityController.text}L of ${_fuelTypeApiString(_selectedFuelType!)} for ₹${_totalAmount.toStringAsFixed(2)}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _placeOrder();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
    }
  }

  void _placeOrder() {
    final quantity = double.tryParse(_quantityController.text) ?? 0;
    ref.read(placeOrderControllerProvider.notifier).placeOrder(
          stationId: widget.station.id,
          slotId: widget.slot.id,
          fuelType: _fuelTypeApiString(_selectedFuelType!),
          quantity: quantity,
          amount: _totalAmount,
          stationName: widget.station.name,
        );
  }

  @override
  Widget build(BuildContext context) {
    final orderState = ref.watch(placeOrderControllerProvider);

    ref.listen<PlaceOrderState>(placeOrderControllerProvider, (_, next) {
      if (next.isSuccess) {
        Fluttertoast.showToast(msg: AppStrings.orderPlacedSuccess);
        // Navigate to success screen with order data
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/order-success',
          (r) => r.settings.name == '/home',
          arguments: next.order,
        );
      } else if (next.isFailure) {
        final errorMsg = next.errorMessage ?? 'Failed to place order';
        
        // Check if slot is no longer available
        if (errorMsg.toLowerCase().contains('slot') && 
            (errorMsg.toLowerCase().contains('not available') || 
             errorMsg.toLowerCase().contains('no longer available') ||
             errorMsg.toLowerCase().contains('already booked'))) {
          Fluttertoast.showToast(
            msg: 'Slot is no longer available. Please select another slot.',
            backgroundColor: Colors.red,
            textColor: Colors.white,
            toastLength: Toast.LENGTH_LONG,
          );
          // Go back to slot selection and refresh
          Navigator.pop(context);
          // The slot screen will refresh when it comes back into view
        } else {
          Fluttertoast.showToast(
            msg: errorMsg,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      }
    });

    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.orderSummary,
          style: TextStyle(
              color: AppColors.secondary, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OrderStationInfo(station: widget.station),
                    const SizedBox(height: AppSpacing.lg),
                    OrderSlotInfo(slot: widget.slot),
                    const SizedBox(height: AppSpacing.lg),
                    Text(AppStrings.selectFuelType, style: AppTextStyles.h4),
                    const SizedBox(height: AppSpacing.md),
                    FuelTypeSelector(
                      fuelTypes: widget.station.fuelTypes,
                      selectedFuelType: _selectedFuelType,
                      onFuelTypeSelected: (type) {
                        setState(() {
                          _selectedFuelType = type;
                          _updatePrice();
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    QuantityStepper(
                      controller: _quantityController,
                      label: AppStrings.quantityLiters,
                      hint: AppStrings.enterQuantity,
                      step: 5.0,
                      min: 5.0,
                      max: 100.0,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.pleaseEnterQuantity;
                        }
                        final q = double.tryParse(value);
                        if (q == null || q <= 0) {
                          return AppStrings.pleaseEnterValidQuantity;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    PriceSummary(
                      pricePerLiter: _pricePerLiter,
                      quantity: _quantityController.text,
                      totalAmount: _totalAmount,
                    ),
                  ],
                ),
              ),
            ),
          ),
          BottomActionBar(
            buttonText: AppStrings.confirmBooking,
            onPressed: orderState.isLoading ? null : _handleConfirmBooking,
            icon: Icons.check_circle,
            isLoading: orderState.isLoading,
          ),
        ],
      ),
    );
  }
}
