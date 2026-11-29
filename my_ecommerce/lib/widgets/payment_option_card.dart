import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/theme.dart';
import '../models/order.dart';
import 'app_card.dart';

class PaymentOptionCard extends StatelessWidget {
  const PaymentOptionCard({
    super.key,
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final PaymentMethod method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      color: selected ? AppColors.paleYellow : AppColors.white,
      borderColor: selected ? AppColors.blue : null,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: method == PaymentMethod.cod
                ? AppColors.blue
                : AppColors.yellow,
            foregroundColor: method == PaymentMethod.cod
                ? AppColors.white
                : AppColors.blue,
            child: Icon(
              method == PaymentMethod.cod
                  ? Icons.payments_outlined
                  : Icons.qr_code_2,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppScope.of(context).strings.paymentName(method),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected ? AppColors.blue : AppColors.muted,
          ),
        ],
      ),
    );
  }
}
