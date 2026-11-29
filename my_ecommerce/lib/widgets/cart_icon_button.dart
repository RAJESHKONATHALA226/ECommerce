import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import '../screens/cart_screen.dart';
import '../state/app_scope.dart';

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final count = state.cartCount;
    return IconButton(
      tooltip: state.strings.cart,
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const CartScreen()),
      ),
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: AppColors.blue,
        label: Text('$count', key: const ValueKey('cart_count')),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
