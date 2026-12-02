import 'product.dart';

class CartItem {
  // CartItem stores a product and how many of it are in the cart.
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int get lineTotal {
    return product.price * quantity;
  }

  Map<String, dynamic> toJson() {
    return {'product': product.toJson(), 'quantity': quantity};
  }

  static CartItem fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }
}
