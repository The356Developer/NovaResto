import 'package:flutter/material.dart';
import 'package:novaresto/core/theme/app_colors.dart';

/// Quiet, flat allergen label.
/// Only turns semantic warning red when [isWarning] is true.
class AllergenChip extends StatelessWidget {
  const AllergenChip({
    required this.label,
    this.isWarning = false,
    super.key,
  });

  final String label;
  final bool isWarning;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: isWarning ? AppColors.dangerSoft : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: isWarning ? AppColors.danger : AppColors.border,
          width: 1,
        ),
      ),
      child: Text(
        isWarning ? 'Allergène : $label' : label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isWarning ? AppColors.danger : AppColors.ink,
        ),
      ),
    );
  }
}
