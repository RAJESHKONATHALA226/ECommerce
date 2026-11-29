import 'cart_item.dart';

enum PaymentMethod { cod, upi }

enum OrderStatus { placed, processing, delivered }

class Order {
  const Order({
    required this.id,
    required this.items,
    required this.paymentMethod,
    required this.placedAt,
  });

  /// Demo timings. There is no backend, so status depends on order age.
  static const processingAfter = Duration(minutes: 1);
  static const deliveredAfter = Duration(minutes: 3);

  final String id;

  /// Snapshot taken at checkout, so later catalogue changes do not alter it.
  final List<CartItem> items;
  final PaymentMethod paymentMethod;
  final DateTime placedAt;

  int get total => items.fold(0, (sum, item) => sum + item.lineTotal);

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  OrderStatus statusAt(DateTime now) {
    final age = now.difference(placedAt);
    if (age >= deliveredAfter) return OrderStatus.delivered;
    if (age >= processingAfter) return OrderStatus.processing;
    return OrderStatus.placed;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'items': items.map((item) => item.toJson()).toList(),
    'paymentMethod': paymentMethod.name,
    'placedAt': placedAt.toIso8601String(),
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    items: (json['items'] as List<dynamic>)
        .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    paymentMethod: PaymentMethod.values.byName(json['paymentMethod'] as String),
    placedAt: DateTime.parse(json['placedAt'] as String),
  );
}
