import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../core/theme.dart';
import '../models/cart_item.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/price_row.dart';
import '../widgets/primary_button.dart';
import '../widgets/product_image.dart';
import '../widgets/quantity_stepper.dart';
import '../widgets/screen_title.dart';
import 'checkout_screen.dart';

/// Screen 2: shopping cart.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final items = state.cartItems;
    final strings = state.strings;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenTitle(strings.yourCart),
            Expanded(
              child: items.isEmpty
                  ? EmptyState(
                      icon: Icons.remove_shopping_cart_outlined,
                      message: strings.cartEmpty,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, index) => _CartTile(
                        key: ValueKey(items[index].product.id),
                        item: items[index],
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: items.isEmpty
          ? null
          : _CartSummary(total: state.cartTotal),
    );
  }
}

class _CartTile extends StatelessWidget {
  const _CartTile({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final product = item.product;
    return AppCard(
      child: Row(
        children: [
          ProductImage(path: product.image, width: 84, height: 84),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        state.strings.productName(product),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    IconButton(
                      key: ValueKey('remove_${product.id}'),
                      tooltip: state.strings.remove,
                      icon: const Icon(Icons.delete, color: AppColors.blue),
                      onPressed: () => state.removeFromCart(product.id),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      formatRupees(item.lineTotal),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    QuantityStepper(
                      quantity: item.quantity,
                      // Removing is done with the bin icon.
                      onDecrement: item.quantity > 1
                          ? () => state.decrement(product.id)
                          : null,
                      onIncrement: item.quantity < AppState.maxQuantity
                          ? () => state.addToCart(product)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.paleSkyBlue,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PriceRow(label: strings.subtotal, value: formatRupees(total)),
              PriceRow(
                label: strings.delivery,
                value: strings.free,
                valueColor: AppColors.blue,
              ),
              PriceRow(
                label: strings.total,
                value: formatRupees(total),
                bold: true,
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: strings.proceedToCheckout,
                color: AppColors.blue,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CheckoutScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
