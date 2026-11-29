import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/formatters.dart';
import '../models/order.dart';
import '../widgets/app_card.dart';
import '../widgets/order_item_row.dart';
import '../widgets/price_row.dart';
import '../widgets/screen_title.dart';
import '../widgets/status_chip.dart';

/// Details for one order, opened from My Orders.
class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    final status = order.statusAt(DateTime.now());

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            ScreenTitle(strings.orderDetails),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SelectableText(
                          '#${order.id}',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        StatusChip(status: status),
                        const Divider(),
                        for (final item in order.items)
                          OrderItemRow(item: item),
                        const Divider(),
                        PriceRow(
                          label: strings.total,
                          value: formatRupees(order.total),
                          bold: true,
                        ),
                        Text(
                          strings.payment(
                            strings.paymentName(order.paymentMethod),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
