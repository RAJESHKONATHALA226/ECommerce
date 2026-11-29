import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/theme.dart';
import '../screens/cart_screen.dart';
import '../screens/my_orders_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    void open(Widget screen) {
      final navigator = Navigator.of(context);
      navigator.pop(); // close the drawer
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
              onTap: () => open(const CartScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text(strings.myOrders),
              onTap: () => open(const MyOrdersScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
