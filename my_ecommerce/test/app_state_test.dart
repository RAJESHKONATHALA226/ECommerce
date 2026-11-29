import 'package:apna_shop/core/formatters.dart';
import 'package:apna_shop/data/products.dart';
import 'package:apna_shop/l10n/app_strings.dart';
import 'package:apna_shop/models/order.dart';
import 'package:apna_shop/services/storage_service.dart';
import 'package:apna_shop/state/app_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MemoryStorageService storage;
  late AppState state;
  final first = dummyProducts[0];
  final second = dummyProducts[1];

  setUp(() {
    storage = MemoryStorageService();
    state = AppState(storage);
  });

  test('cart count and total follow quantity changes', () {
    state
      ..addToCart(first)
      ..addToCart(first)
      ..addToCart(second);
    expect(state.cartCount, 3);
    expect(state.cartTotal, first.price * 2 + second.price);

    state.decrement(first.id);
    state.removeFromCart(second.id);
    expect(state.cartCount, 1);
    expect(state.cartTotal, first.price);

    state.decrement(first.id);
    expect(state.cartItems, isEmpty);
  });

  test('quantity is capped', () {
    for (var i = 0; i < AppState.maxQuantity + 5; i++) {
      state.addToCart(first);
    }
    expect(state.quantityOf(first.id), AppState.maxQuantity);
  });

  test('orders get unique ids, clear the cart and persist', () async {
    state.addToCart(first);
    final a = await state.placeOrder(
      paymentMethod: PaymentMethod.cod,
      address: 'A',
      phoneNumber: '9876543210',
    );
    expect(state.cartItems, isEmpty);

    state.addToCart(second);
    final b = await state.placeOrder(
      paymentMethod: PaymentMethod.upi,
      address: 'B',
      phoneNumber: '9123456789',
    );
    expect(a.id, isNot(b.id));

    state.addToCart(first);
    await Future<void>.delayed(Duration.zero);

    final restored = AppState(storage);
    await restored.load();
    expect(restored.orders.map((o) => o.id), [b.id, a.id]);
    expect(restored.orders.first.paymentMethod, PaymentMethod.upi);
    expect(restored.orders.first.total, second.price);
    expect(restored.orders.first.address, 'B');
    expect(restored.orders.first.phoneNumber, '9123456789');
    expect(restored.quantityOf(first.id), 1);
  });

  test('empty cart cannot be ordered', () {
    expect(
      () => state.placeOrder(paymentMethod: PaymentMethod.cod, address: 'A'),
      throwsStateError,
    );
  });

  test('corrupt saved data does not crash loading', () async {
    await storage.write('cart_v1', 'not json');
    await storage.write('orders_v1', '{}');
    await state.load();
    expect(state.cartItems, isEmpty);
    expect(state.orders, isEmpty);
  });

  test('status moves from placed to delivered with age', () {
    final start = DateTime(2026, 1, 1);
    final order = Order(
      id: 'x',
      items: const [],
      paymentMethod: PaymentMethod.cod,
      placedAt: start,
      address: 'A',
    );
    expect(order.statusAt(start), OrderStatus.placed);
    expect(
      order.statusAt(start.add(Order.processingAfter)),
      OrderStatus.processing,
    );
    expect(
      order.statusAt(start.add(Order.deliveredAfter)),
      OrderStatus.delivered,
    );
  });

  test('language choice persists', () async {
    state.setLanguage(AppLanguage.telugu);
    await Future<void>.delayed(Duration.zero);

    final restored = AppState(storage);
    await restored.load();
    expect(restored.language, AppLanguage.telugu);
  });

  test('every product and category has a Telugu name', () {
    const telugu = TeluguStrings();
    for (final product in dummyProducts) {
      expect(telugu.productNames, contains(product.id));
    }
    for (final key in categoryKeys) {
      expect(telugu.categories, contains(key));
    }
  });

  test('rupees use Indian digit grouping', () {
    expect(formatRupees(0), '₹0');
    expect(formatRupees(999), '₹999');
    expect(formatRupees(3198), '₹3,198');
    expect(formatRupees(123456), '₹1,23,456');
    expect(formatRupees(12345678), '₹1,23,45,678');
  });
}
