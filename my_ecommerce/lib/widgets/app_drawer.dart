import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/app_state.dart';
import '../core/theme.dart';
import '../screens/cart_screen.dart';
import '../screens/my_orders_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    const strings = EnglishStrings();
    void open(Widget screen) {
      final navigator = Navigator.of(context);
      navigator.pop();
      navigator.push(MaterialPageRoute<void>(builder: (_) => screen));
    }

    return Drawer(
      backgroundColor: AppColors.paleSkyBlue,
      child: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                '${strings.appFirst}${strings.appSecond}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.blue,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(strings.home),
              onTap: () => Navigator.of(context).pop(),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined),
              title: Text(strings.cart),
              onTap: () => open(CartScreen(state: state)),
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text(strings.myOrders),
              onTap: () => open(MyOrdersScreen(state: state)),
            ),
          ],
        ),
      ),
    );
  }
}
