import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../station/model/station_model.dart';
import '../../slot/widget/order_station_info.dart';
import '../../common/widgets/fuel_type_selector.dart';
import '../../common/widgets/price_summary.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/widgets/custom_button.dart';
import '../../common/widgets/custom_text_field.dart';
import '../controller/order_controller.dart';
import '../state/order_state.dart';

class PlaceOrderScreen extends ConsumerStatefulWidget {
  final StationModel station;

  const PlaceOrderScreen({super.key, required this.station});

  @override
  ConsumerState<PlaceOrderScreen> createState() => _PlaceOrderScreenState();
}

class _PlaceOrderScreenState extends ConsumerState<PlaceOrderScreen> {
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

  void _handlePlaceOrder() {
    if (_formKey.currentState!.validate() && _selectedFuelType != null) {
      final quantity = double.tryParse(_quantityController.text) ?? 0;
      // PlaceOrderScreen requires a slotId — navigate via slot selection instead
      // This screen is a fallback; slot is required by API
      Fluttertoast.showToast(
        msg: 'Please select a slot first from station details',
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderState = ref.watch(placeOrderControllerProvider);

    ref.listen<PlaceOrderState>(placeOrderControllerProvider, (_, next) {
      if (next.isSuccess) {
        Fluttertoast.showToast(msg: AppStrings.orderPlacedSuccess);
        Navigator.pushNamedAndRemoveUntil(
            context, '/order-success', (r) => r.settings.name == '/home');
      } else if (next.isFailure) {
        Fluttertoast.showToast(
          msg: next.errorMessage ?? 'Failed to place order',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.placeOrder,
          style: TextStyle(
              color: AppColors.secondary, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderStationInfo(station: widget.station),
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
              CustomTextField(
                label: AppStrings.quantityLiters,
                hint: AppStrings.enterQuantity,
                controller: _quantityController,
                keyboardType: TextInputType.number,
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
              const SizedBox(height: AppSpacing.xxl),
              CustomButton(
                text: AppStrings.confirmOrder,
                onPressed: orderState.isLoading ? null : _handlePlaceOrder,
                isLoading: orderState.isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
