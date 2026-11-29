import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/products.dart';
import '../l10n/app_strings.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../services/storage_service.dart';

/// Single source of truth for the cart and order history.
class AppState extends ChangeNotifier {
  AppState(this._storage);

  static const maxQuantity = 10;
  static const _cartKey = 'cart_v1';
  static const _ordersKey = 'orders_v1';
  static const _languageKey = 'language_v1';

  final StorageService _storage;
  final Random _random = Random();

  /// Product id -> quantity. Keeps the order in which items were added.
  final Map<String, int> _cart = {};
  final List<Order> _orders = [];

  AppLanguage _language = AppLanguage.english;

  AppLanguage get language => _language;

  AppStrings get strings => AppStrings.of(_language);

  void setLanguage(AppLanguage language) {
    if (language == _language) return;
    _language = language;
    notifyListeners();
    _save(_languageKey, language.code);
  }

  List<CartItem> get cartItems => [
    for (final entry in _cart.entries)
      CartItem(product: _productById(entry.key)!, quantity: entry.value),
  ];

  /// Total units in the cart (shown on the cart badge).
  int get cartCount => _cart.values.fold(0, (sum, q) => sum + q);

  int get cartTotal => cartItems.fold(0, (sum, item) => sum + item.lineTotal);

  /// Newest first.
  List<Order> get orders => List.unmodifiable(_orders);

  int quantityOf(String productId) => _cart[productId] ?? 0;

  Product? _productById(String id) {
    for (final product in dummyProducts) {
      if (product.id == id) return product;
    }
    return null;
  }

  /// Restores saved data. Unreadable data is skipped so the app still opens.
  Future<void> load() async {
    _cart.clear();
    _orders.clear();

    try {
      final code = _storage.read(_languageKey);
      _language = AppLanguage.values.firstWhere(
        (language) => language.code == code,
        orElse: () => AppLanguage.english,
      );
    } catch (error) {
      debugPrint('Could not restore language: $error');
    }

    try {
      final raw = _storage.read(_cartKey);
      if (raw != null) {
        final saved = jsonDecode(raw) as Map<String, dynamic>;
        for (final entry in saved.entries) {
          final quantity = entry.value as int;
          if (_productById(entry.key) != null && quantity > 0) {
            _cart[entry.key] = min(quantity, maxQuantity);
          }
        }
      }
    } catch (error) {
      debugPrint('Could not restore cart: $error');
    }

    try {
      final raw = _storage.read(_ordersKey);
      if (raw != null) {
        _orders.addAll(
          (jsonDecode(raw) as List<dynamic>).map(
            (e) => Order.fromJson(e as Map<String, dynamic>),
          ),
        );
      }
    } catch (error) {
      debugPrint('Could not restore orders: $error');
    }

    notifyListeners();
  }

  void addToCart(Product product) {
    final quantity = quantityOf(product.id);
    if (quantity >= maxQuantity) return;
    _cart[product.id] = quantity + 1;
    _cartChanged();
  }

  /// Lowers the quantity by one; the item is removed when it reaches zero.
  void decrement(String productId) {
    final quantity = quantityOf(productId);
    if (quantity == 0) return;
    if (quantity == 1) {
      _cart.remove(productId);
    } else {
      _cart[productId] = quantity - 1;
    }
    _cartChanged();
  }

  void removeFromCart(String productId) {
    if (_cart.remove(productId) != null) _cartChanged();
  }

  Future<Order> placeOrder({
    required PaymentMethod paymentMethod,
    required String address,
    String phoneNumber = '',
  }) async {
    if (_cart.isEmpty) {
      throw StateError('Cannot place an order with an empty cart.');
    }
    final now = DateTime.now();
    final order = Order(
      id: _newOrderId(now),
      items: List.unmodifiable(cartItems),
      paymentMethod: paymentMethod,
      placedAt: now,
      address: address,
      phoneNumber: phoneNumber,
    );
    _orders.insert(0, order);
    _cart.clear();
    notifyListeners();
    await _saveOrders();
    await _saveCart();
    return order;
  }

  /// Date plus a random suffix, re-drawn if it matches a stored order.
  String _newOrderId(DateTime now) {
    String two(int n) => n.toString().padLeft(2, '0');
    final date = '${two(now.year % 100)}${two(now.month)}${two(now.day)}';
    String id;
    do {
      final suffix = _random.nextInt(1000000).toString().padLeft(6, '0');
      id = 'ORD-$date-$suffix';
    } while (_orders.any((order) => order.id == id));
    return id;
  }

  void _cartChanged() {
    notifyListeners();
    _saveCart();
  }

  Future<void> _saveCart() => _save(_cartKey, jsonEncode(_cart));

  Future<void> _saveOrders() => _save(
    _ordersKey,
    jsonEncode(_orders.map((order) => order.toJson()).toList()),
  );

  Future<void> _save(String key, String value) async {
    try {
      await _storage.write(key, value);
    } catch (error) {
      debugPrint('Could not save $key: $error');
    }
  }
}
