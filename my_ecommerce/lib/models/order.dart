import 'cart_item.dart';

enum PaymentMethod { cod, upi }

enum OrderStatus { placed, processing, delivered }

class Order {
  const Order({
    required this.id,
    required this.items,
    required this.paymentMethod,
  });

  final String id;

  /// Snapshot taken at checkout, so later catalogue changes do not alter it.
  final List<CartItem> items;
  final PaymentMethod paymentMethod;

  int get total => items.fold(0, (sum, item) => sum + item.lineTotal);

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  Map<String, dynamic> toJson() => {
    'id': id,
    'items': items.map((item) => item.toJson()).toList(),
    'paymentMethod': paymentMethod.name,
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    items: (json['items'] as List<dynamic>)
        .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
        .toList(),
    paymentMethod: PaymentMethod.values.byName(json['paymentMethod'] as String),
  );
}
