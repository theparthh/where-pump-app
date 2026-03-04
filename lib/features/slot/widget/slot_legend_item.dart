import 'package:flutter/material.dart';
import '../../common/theme/app_text_styles.dart';

class SlotLegendItem extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String label;

  const SlotLegendItem({
    super.key,
    required this.color,
    required this.borderColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: borderColor),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.labelSmall),
      ],
    );
  }
}
