import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/theme.dart';
import '../models/order.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = switch (status) {
      OrderStatus.placed => AppColors.paleSkyBlue,
      OrderStatus.processing => AppColors.skyBlue,
      OrderStatus.delivered => AppColors.paleYellow,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        AppScope.of(context).strings.statusName(status),
        style: TextStyle(
          color: AppColors.blue,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
