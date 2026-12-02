import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../l10n/app_strings.dart';
import '../screens/cart_screen.dart';
import '../state/app_state.dart';

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final count = state.cartCount;
    return IconButton(
      tooltip: const EnglishStrings().cart,
      onPressed: () => Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => CartScreen(state: state))),
      icon: Badge(
        isLabelVisible: count > 0,
        backgroundColor: AppColors.blue,
        label: Text('$count', key: const ValueKey('cart_count')),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
