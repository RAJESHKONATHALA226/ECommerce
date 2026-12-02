import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../models/order.dart';
import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/screen_title.dart';
import '../widgets/status_chip.dart';
import 'order_details_screen.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key, required this.state});

  final AppState state;

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    const strings = EnglishStrings();
    final orders = state.orders;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenTitle(strings.myOrders),
            Expanded(
              child: orders.isEmpty
                  ? EmptyState(
                      icon: Icons.receipt_long_outlined,
                      message: strings.noOrders,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: orders.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, index) => _OrderCard(
                        key: ValueKey(orders[index].id),
                        order: orders[index],
                        status: OrderStatus.placed,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({super.key, required this.order, required this.status});

  final Order order;
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    const strings = EnglishStrings();
    String products = '';
    for (int index = 0; index < order.items.length; index++) {
      final item = order.items[index];
      if (index > 0) {
        products = '$products, ';
      }
      products =
          '$products${strings.productName(item.product)} × ${item.quantity}';
    }

    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => OrderDetailsScreen(order: order),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '#${order.id}',
            style: const TextStyle(
              color: AppColors.blue,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(products),
          const SizedBox(height: 8),
          Text(
            strings.totalAmount(strings.formatRupees(order.total)),
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          Text(strings.payment(strings.paymentName(order.paymentMethod))),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              StatusChip(status: status),
              Text(
                strings.viewDetails,
                style: const TextStyle(
                  color: AppColors.blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
