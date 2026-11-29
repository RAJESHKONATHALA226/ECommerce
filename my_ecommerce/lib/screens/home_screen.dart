import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/theme.dart';
import '../data/products.dart';
import '../widgets/app_drawer.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_card.dart';

/// Screen 1: product listing.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    final extraHeight = MediaQuery.textScalerOf(context).scale(60) - 60;

    return Scaffold(
      drawer: const AppDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 56,
              child: Row(
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      tooltip: strings.appFirst,
                      icon: const Icon(Icons.menu),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: strings.appFirst,
                            style: const TextStyle(color: AppColors.blue),
                          ),
                          TextSpan(
                            text: strings.appSecond,
                            style: const TextStyle(color: AppColors.blue),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  const CartIconButton(),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 240,
                  mainAxisExtent: 260 + extraHeight,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: dummyProducts.length,
                itemBuilder: (_, index) => ProductCard(
                  key: ValueKey(dummyProducts[index].id),
                  product: dummyProducts[index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
