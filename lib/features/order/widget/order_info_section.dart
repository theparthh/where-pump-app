import 'package:flutter/material.dart';
import 'order_section.dart';
import 'order_info_row.dart';

class OrderInfoSection extends StatelessWidget {
  final String fuelTypeName;
  final double quantity;
  final double pricePerLiter;

  const OrderInfoSection({
    super.key,
    required this.fuelTypeName,
    required this.quantity,
    required this.pricePerLiter,
  });

  @override
  Widget build(BuildContext context) {
    return OrderSection(
      title: 'Order Information',
      children: [
        OrderInfoRow(label: 'Fuel Type', value: fuelTypeName),
        OrderInfoRow(label: 'Quantity', value: '$quantity Liters'),
        OrderInfoRow(
          label: 'Price per Liter',
          value: '₹${pricePerLiter.toStringAsFixed(2)}',
        ),
      ],
    );
  }
}
