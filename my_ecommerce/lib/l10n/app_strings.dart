
import '../models/order.dart';
import '../models/product.dart';

// Available languages
enum AppLanguage {
  english('en', 'English');

  const AppLanguage(this.code, this.nativeName);

  final String code;
  final String nativeName;
}

// All app text
abstract class AppStrings {
  const AppStrings();

  // Get text based on selected language
  static AppStrings of(AppLanguage language) {
    return const EnglishStrings();
  }

  // App titles
  String get appFirst;
  String get appSecond;

  // Navigation
  String get home;
  String get cart;
  String get myOrders;

  // Products
  String get searchHint;
  String get noProducts;
  String get addToCart;
  String get remove;
  String get decrease;
  String get increase;

  // Cart
  String get yourCart;
  String get cartEmpty;
  String get subtotal;
  String get delivery;
  String get free;
  String get total;
  String get proceedToCheckout;

  // Checkout
  String get checkout;
  String get totalPayable;
  String get paymentMethod;
  String get confirmOrder;
  String get cod;
  String get upi;
  String get noRealMoney;
  String get upiId;
  String get invalidUpi;
  String get simulating;
  String get cancel;

  // Order success
  String get orderSuccess;
  String get orderConfirmed;
  String get orderId;
  String get thankYou;
  String get continueShopping;

  // Orders
  String get noOrders;
  String get viewDetails;
  String get orderDetails;
  String get whereIsOrder;
  String get items;

  // Order status
  String get statusPlaced;
  String get statusProcessing;
  String get statusDelivered;

  // Text with dynamic values
  String pay(String amount);
  String payment(String method);
  String totalAmount(String amount);
  String quantityPrice(int quantity, String price);

  // Category names
  Map<String, String> get categories;

  // Product names
  Map<String, String> get productNames;

  // Get translated product name
  String productName(Product product) {
    return productNames[product.id] ?? product.name;
  }

  // Get payment method name
  String paymentName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cod:
        return cod;

      case PaymentMethod.upi:
        return upi;
    }
  }

  // Get order status name
  String statusName(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
        return statusPlaced;

      case OrderStatus.processing:
        return statusProcessing;

      case OrderStatus.delivered:
        return statusDelivered;
    }
  }
}

// English language text
class EnglishStrings extends AppStrings {
  const EnglishStrings();

  @override
  String get appFirst => 'MY';

  @override
  String get appSecond => 'Ecommerce';

  // Navigation
  @override
  String get home => 'Home';

  @override
  String get cart => 'Cart';

  @override
  String get myOrders => 'My Orders';

  // Products
  @override
  String get searchHint =>
      'Search "Kurti", "Masala" or "Earphones"…';

  @override
  String get noProducts => 'No products found';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get remove => 'Remove';

  @override
  String get decrease => 'Decrease quantity';

  @override
  String get increase => 'Increase quantity';

  // Cart
  @override
  String get yourCart => 'Your Cart';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get delivery => 'Delivery';

  @override
  String get free => 'Free';

  @override
  String get total => 'Total';

  @override
  String get proceedToCheckout => 'Proceed to Checkout';

  // Checkout
  @override
  String get checkout => 'Checkout';

  @override
  String get totalPayable => 'Total Payable';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get confirmOrder => 'Confirm Order';

  @override
  String get cod => 'Cash on Delivery (COD)';

  @override
  String get upi => 'UPI Payment (Demo)';

  @override
  String get noRealMoney => 'No real money will be charged.';

  @override
  String get upiId => 'UPI ID';

  @override
  String get invalidUpi => 'Enter a valid UPI ID, e.g. name@bank';

  @override
  String get simulating => 'Simulating payment…';

  @override
  String get cancel => 'Cancel';

  // Order success
  @override
  String get orderSuccess => 'Order Success!';

  @override
  String get orderConfirmed => 'Your order is confirmed.';

  @override
  String get orderId => 'Order ID';

  @override
  String get thankYou => 'Thank you';

  @override
  String get continueShopping => 'Continue Shopping';

  // Orders
  @override
  String get noOrders => 'No orders yet';

  @override
  String get viewDetails => 'View details ›';

  @override
  String get orderDetails => 'Order Details';

  @override
  String get whereIsOrder => 'Where is your order?';

  @override
  String get items => 'Items';

  // Order status
  @override
  String get statusPlaced => 'Placed';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get statusDelivered => 'Delivered';

  // Dynamic text
  @override
  String pay(String amount) {
    return 'Pay $amount';
  }

  @override
  String payment(String method) {
    return 'Payment: $method';
  }

  @override
  String totalAmount(String amount) {
    return 'Total: $amount';
  }

  @override
  String quantityPrice(int quantity, String price) {
    return 'Qty $quantity × $price';
  }

  // Product categories
  @override
  Map<String, String> get categories {
    return const {
      'All': 'All',
      'festival': 'Festival Wear',
      'electronics': 'Electronics',
      'home': 'Pooja & Kitchen',
    };
  }

  // No product names are translated yet
  @override
  Map<String, String> get productNames {
    return const {};
  }
}
