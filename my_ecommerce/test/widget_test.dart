import 'package:myecommerceapp/app/myecommerceapp.dart';
import 'package:myecommerceapp/l10n/app_strings.dart';
import 'package:myecommerceapp/services/storage_service.dart';
import 'package:myecommerceapp/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('COD flow: add, checkout, confirm, view orders', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final state = AppState(StorageService.memory());
    await tester.pumpWidget(MYEcommerceApp(state: state));

    await tester.tap(find.byKey(const ValueKey('add_p1')));
    await tester.pumpAndSettle();
    expect(state.cartCount, 1);
    expect(find.byKey(const ValueKey('cart_count')), findsOneWidget);

    const strings = EnglishStrings();
    await tester.tap(find.byTooltip(strings.cart));
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.proceedToCheckout));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('street_address')), findsNothing);
    expect(find.byKey(const ValueKey('phone_number')), findsNothing);
    expect(find.byKey(const ValueKey('pay_cod')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('confirm_order')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('success_order_id')), findsOneWidget);
    expect(state.orders, hasLength(1));
    expect(state.cartCount, 0);

    final button = find.text(strings.myOrders);
    await tester.scrollUntilVisible(
      button,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('#${state.orders.first.id}'), findsOneWidget);
  });

  testWidgets('home shows only product listing and simple navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MYEcommerceApp(state: AppState(StorageService.memory())),
    );
    expect(find.text('Classic Sneakers'), findsOneWidget);
    expect(find.byTooltip('Cart'), findsOneWidget);
    expect(find.text('Search "Kurti", "Masala" or "Earphones"…'), findsNothing);
    expect(find.text('Festival Wear'), findsNothing);
  });
}
