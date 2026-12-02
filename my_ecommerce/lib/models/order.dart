import 'cart_item.dart';

enum PaymentMethod { cod, upi }

enum OrderStatus { placed, processing, delivered }

class Order {
  // Order stores every item that was bought and the payment method.
  const Order({
    required this.id,
    required this.items,
    required this.paymentMethod,
  });

  final String id;

  final List<CartItem> items;
  final PaymentMethod paymentMethod;

  int get total {
    int result = 0;
    for (CartItem item in items) {
      result = result + item.lineTotal;
    }
    return result;
  }

  int get itemCount {
    int result = 0;
    for (CartItem item in items) {
      result = result + item.quantity;
    }
    return result;
  }

  Map<String, dynamic> toJson() {
    List<Map<String, dynamic>> savedItems = [];
    for (CartItem item in items) {
      savedItems.add(item.toJson());
    }

    return {'id': id, 'items': savedItems, 'paymentMethod': paymentMethod.name};
  }

  static Order fromJson(Map<String, dynamic> json) {
    List<CartItem> savedItems = [];
    List<dynamic> itemData = json['items'] as List<dynamic>;

    for (dynamic value in itemData) {
      Map<String, dynamic> itemMap = value as Map<String, dynamic>;
      savedItems.add(CartItem.fromJson(itemMap));
    }

    String paymentText = json['paymentMethod'] as String;
    PaymentMethod paymentMethod = PaymentMethod.cod;
    if (paymentText == PaymentMethod.upi.name) {
      paymentMethod = PaymentMethod.upi;
    }

    return Order(
      id: json['id'] as String,
      items: savedItems,
      paymentMethod: paymentMethod,
    );
  }
}
