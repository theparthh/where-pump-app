import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../station/model/station_model.dart';
import '../model/slot_model.dart';
import '../widget/order_station_info.dart';
import '../widget/order_slot_info.dart';
import '../../common/widgets/fuel_type_selector.dart';
import '../../common/widgets/price_summary.dart';
import '../../common/widgets/bottom_action_bar.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/widgets/custom_text_field.dart';

class OrderSummaryScreen extends StatefulWidget {
  final StationModel station;
  final SlotModel slot;

  const OrderSummaryScreen({
    super.key,
    required this.station,
    required this.slot,
  });

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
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
        default:
          _pricePerLiter = 0;
      }
    });
  }

  double get _totalAmount {
    final quantity = double.tryParse(_quantityController.text) ?? 0;
    return quantity * _pricePerLiter;
  }

  void _handleConfirmBooking() {
    if (_formKey.currentState!.validate() && _selectedFuelType != null) {
      Navigator.pushNamed(context, '/order-success');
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
          AppStrings.orderSummary,
          style: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.secondary),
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
                    CustomTextField(
                      label: AppStrings.quantityLiters,
                      hint: AppStrings.enterQuantity,
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      prefixIcon: const Icon(Icons.local_gas_station),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.pleaseEnterQuantity;
                        }
                        final quantity = double.tryParse(value);
                        if (quantity == null || quantity <= 0) {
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
            onPressed: _handleConfirmBooking,
            icon: Icons.check_circle,
          ),
        ],
      ),
    );
  }
}
