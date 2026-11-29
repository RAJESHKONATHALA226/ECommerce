import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../core/theme.dart';
import '../models/product.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';
import 'app_card.dart';
import 'product_image.dart';
import 'quantity_stepper.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final quantity = state.quantityOf(product.id);
    final strings = state.strings;

    return AppCard(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: ProductImage(path: product.image)),
          const SizedBox(height: 8),
          Text(
            strings.productName(product),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            formatRupees(product.price),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 38,
            child: quantity == 0
                ? FilledButton(
                    key: ValueKey('add_${product.id}'),
                    onPressed: () => state.addToCart(product),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.blue,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    child: FittedBox(child: Text(strings.addToCart)),
                  )
                : Center(
                    child: QuantityStepper(
                      quantity: quantity,
                      onDecrement: () => state.decrement(product.id),
                      onIncrement: quantity < AppState.maxQuantity
                          ? () => state.addToCart(product)
                          : null,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
