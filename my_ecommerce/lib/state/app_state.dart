
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/products.dart';
import '../l10n/app_strings.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/product.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState(this._storage);

  // Maximum quantity of one product
  static const int maxQuantity = 10;

  // Keys used to save data
  static const String _cartKey = 'cart_v1';
  static const String _ordersKey = 'orders_v1';
  static const String _languageKey = 'language_v1';

  final StorageService _storage;
  final Random _random = Random();

  // Product ID and quantity
  final Map<String, int> _cart = {};

  // All placed orders
  final List<Order> _orders = [];

  // Selected language
  AppLanguage _language = AppLanguage.english;

  // Get selected language
  AppLanguage get language => _language;

  // Get text in selected language
  AppStrings get strings {
    return AppStrings.of(_language);
  }

  // Change language
  void setLanguage(AppLanguage language) {
    if (_language == language) {
      return;
    }

    _language = language;

    notifyListeners();

    _save(_languageKey, language.code);
  }

  // Get cart products
  List<CartItem> get cartItems {
    List<CartItem> items = [];

    for (String productId in _cart.keys) {
      Product? product = _productById(productId);

      if (product != null) {
        items.add(
          CartItem(
            product: product,
            quantity: _cart[productId]!,
          ),
        );
      }
    }

    return items;
  }

  // Get total number of products in cart
  int get cartCount {
    int count = 0;

    for (int quantity in _cart.values) {
      count = count + quantity;
    }

    return count;
  }

  // Get total cart price
  int get cartTotal {
    int total = 0;

    for (CartItem item in cartItems) {
      total = total + item.lineTotal;
    }

    return total;
  }

  // Get all orders
  List<Order> get orders {
    return List.unmodifiable(_orders);
  }

  // Get quantity of a product
  int quantityOf(String productId) {
    return _cart[productId] ?? 0;
  }

  // Find product using its ID
  Product? _productById(String id) {
    for (Product product in dummyProducts) {
      if (product.id == id) {
        return product;
      }
    }

    return null;
  }

  // Load saved cart, orders and language
  Future<void> load() async {
    _cart.clear();
    _orders.clear();

    // Load language
    try {
      String? savedLanguage = _storage.read(_languageKey);

      for (AppLanguage language in AppLanguage.values) {
        if (language.code == savedLanguage) {
          _language = language;
          break;
        }
      }
    } catch (error) {
      debugPrint('Could not restore language: $error');
    }

    // Load cart
    try {
      String? savedCart = _storage.read(_cartKey);

      if (savedCart != null) {
        Map<String, dynamic> data =
            jsonDecode(savedCart) as Map<String, dynamic>;

        data.forEach((productId, quantity) {
          if (_productById(productId) != null && quantity is int) {
            if (quantity > 0) {
              _cart[productId] = min(quantity, maxQuantity);
            }
          }
        });
      }
    } catch (error) {
      debugPrint('Could not restore cart: $error');
    }

    // Load orders
    try {
      String? savedOrders = _storage.read(_ordersKey);

      if (savedOrders != null) {
        List<dynamic> data = jsonDecode(savedOrders) as List<dynamic>;

        for (var item in data) {
          _orders.add(
            Order.fromJson(item as Map<String, dynamic>),
          );
        }
      }
    } catch (error) {
      debugPrint('Could not restore orders: $error');
    }

    notifyListeners();
  }

  // Add product to cart
  void addToCart(Product product) {
    int quantity = quantityOf(product.id);

    if (quantity >= maxQuantity) {
      return;
    }

    _cart[product.id] = quantity + 1;

    _cartChanged();
  }

  // Decrease product quantity
  void decrement(String productId) {
    int quantity = quantityOf(productId);

    if (quantity == 0) {
      return;
    }

    if (quantity == 1) {
      _cart.remove(productId);
    } else {
      _cart[productId] = quantity - 1;
    }

    _cartChanged();
  }

  // Remove product from cart
  void removeFromCart(String productId) {
    _cart.remove(productId);

    _cartChanged();
  }

  // Place an order
  Future<Order> placeOrder({
    required PaymentMethod paymentMethod,
  }) async {
    if (_cart.isEmpty) {
      throw StateError('Cart is empty');
    }

    Order order = Order(
      id: _newOrderId(),
      items: List.unmodifiable(cartItems),
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, order);

    _cart.clear();

    notifyListeners();

    _saveOrders();
    _saveCart();

    return order;
  }

  // Generate unique order ID
  String _newOrderId() {
    String orderId;

    do {
      int number = _random.nextInt(1000000);

      String numberText = number.toString().padLeft(6, '0');

      orderId = 'ORD-$numberText';
    } while (_orders.any((order) => order.id == orderId));

    return orderId;
  }

  // Update cart and save it
  void _cartChanged() {
    notifyListeners();

    _saveCart();
  }

  // Save cart
  void _saveCart() {
    _save(_cartKey, jsonEncode(_cart));
  }

  // Save orders
  void _saveOrders() {
    List<Map<String, dynamic>> orderData = [];

    for (Order order in _orders) {
      orderData.add(order.toJson());
    }

    _save(_ordersKey, jsonEncode(orderData));
  }

  // Save data using storage service
  void _save(String key, String value) {
    try {
      _storage.write(key, value);
    } catch (error) {
      debugPrint('Could not save $key: $error');
    }
  }
}
