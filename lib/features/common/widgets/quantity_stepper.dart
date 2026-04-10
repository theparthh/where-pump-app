import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

class QuantityStepper extends StatelessWidget {
  final TextEditingController controller;
  final double step;
  final double min;
  final double? max;
  final String label;
  final String? hint;
  final String? Function(String?)? validator;

  const QuantityStepper({
    super.key,
    required this.controller,
    this.step = 1.0,
    this.min = 0.0,
    this.max,
    required this.label,
    this.hint,
    this.validator,
  });

  void _increment() {
    final current = double.tryParse(controller.text) ?? min;
    final newValue = current + step;
    if (max == null || newValue <= max!) {
      controller.text = newValue.toStringAsFixed(step < 1 ? 1 : 0);
    }
  }

  void _decrement() {
    final current = double.tryParse(controller.text) ?? min;
    final newValue = current - step;
    if (newValue >= min) {
      controller.text = newValue.toStringAsFixed(step < 1 ? 1 : 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            // Decrement button
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: AppColors.border),
              ),
              child: IconButton(
                onPressed: _decrement,
                icon: const Icon(Icons.remove, color: AppColors.primary),
                padding: const EdgeInsets.all(AppSpacing.sm),
                constraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Text field
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    borderSide: const BorderSide(color: AppColors.primary, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    borderSide: const BorderSide(color: AppColors.error),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.md,
                  ),
                ),
                validator: validator,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            // Increment button
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: IconButton(
                onPressed: _increment,
                icon: const Icon(Icons.add, color: AppColors.secondary),
                padding: const EdgeInsets.all(AppSpacing.sm),
                constraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
