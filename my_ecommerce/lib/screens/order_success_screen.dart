import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../core/theme.dart';
import '../models/order.dart';
import '../widgets/app_card.dart';
import '../widgets/order_item_row.dart';
import '../widgets/price_row.dart';
import '../widgets/primary_button.dart';
import 'my_orders_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({
    super.key,
    required this.order,
    required this.state,
  });

  final Order order;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    const strings = EnglishStrings();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            const Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.blue,
                child: Icon(Icons.check, color: AppColors.white, size: 56),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${strings.orderSuccess}\n${strings.orderConfirmed}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 20),
            AppCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(strings.orderId, textAlign: TextAlign.center),
                  SelectableText(
                    order.id,
                    key: const ValueKey('success_order_id'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Divider(height: 28),
                  for (final item in order.items) OrderItemRow(item: item),
                  const Divider(),
                  PriceRow(
                    label: strings.total,
                    value: const EnglishStrings().formatRupees(order.total),
                    bold: true,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    strings.payment(strings.paymentName(order.paymentMethod)),
                  ),
                  const SizedBox(height: 12),
                  Text(strings.thankYou, textAlign: TextAlign.center),
                ],
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: strings.myOrders,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => MyOrdersScreen(state: state),
                ),
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: strings.continueShopping,
              color: AppColors.blue,
              onPressed: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
            ),
          ],
        ),
      ),
    );
  }
}
