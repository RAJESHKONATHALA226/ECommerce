import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../core/theme.dart';
import '../models/order.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = AppColors.paleSkyBlue;
    if (status == OrderStatus.processing) {
      backgroundColor = AppColors.skyBlue;
    } else if (status == OrderStatus.delivered) {
      backgroundColor = AppColors.paleYellow;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        const EnglishStrings().statusName(status),
        style: TextStyle(
          color: AppColors.blue,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
