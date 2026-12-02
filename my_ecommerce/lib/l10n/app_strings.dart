import '../models/order.dart';
import '../models/product.dart';

// Simple English strings for the app.
class EnglishStrings {
  // Simple English text class. It contains no translation logic.
  const EnglishStrings();

  String formatRupees(int amount) {
    String digits = amount.abs().toString();
    String result = digits;

    if (digits.length > 3) {
      String head = digits.substring(0, digits.length - 3);
      String tail = digits.substring(digits.length - 3);
      List<String> groups = [];

      while (head.length > 2) {
        groups.insert(0, head.substring(head.length - 2));
        head = head.substring(0, head.length - 2);
      }

      groups.insert(0, head);
      result = '${groups.join(',')},$tail';
    }

    if (amount < 0) {
      return '-₹$result';
    }
    return '₹$result';
  }

  String get appFirst => 'MY';
  String get appSecond => 'Ecommerce';

  String get home => 'Home';
  String get cart => 'Cart';
  String get myOrders => 'My Orders';

  String get noProducts => 'No products found';
  String get addToCart => 'Add to Cart';
  String get remove => 'Remove';
  String get decrease => 'Decrease quantity';
  String get increase => 'Increase quantity';

  String get yourCart => 'Your Cart';
  String get cartEmpty => 'Your cart is empty';
  String get subtotal => 'Subtotal';
  String get delivery => 'Delivery';
  String get free => 'Free';
  String get total => 'Total';
  String get proceedToCheckout => 'Proceed to Checkout';

  String get checkout => 'Checkout';
  String get totalPayable => 'Total Payable';
  String get paymentMethod => 'Payment Method';
  String get confirmOrder => 'Confirm Order';
  String get cod => 'Cash on Delivery (COD)';
  String get upi => 'UPI Payment (Demo)';
  String get noRealMoney => 'No real money will be charged.';
  String get upiId => 'UPI ID';
  String get invalidUpi => 'Enter a valid UPI ID, e.g. name@bank';
  String get simulating => 'Simulating payment…';
  String get cancel => 'Cancel';

  String get orderSuccess => 'Order Success!';
  String get orderConfirmed => 'Your order is confirmed.';
  String get orderId => 'Order ID';
  String get thankYou => 'Thank you';
  String get continueShopping => 'Continue Shopping';

  String get noOrders => 'No orders yet';
  String get viewDetails => 'View details ›';
  String get orderDetails => 'Order Details';
  String get items => 'Items';

  String get statusPlaced => 'Placed';
  String get statusProcessing => 'Processing';
  String get statusDelivered => 'Delivered';

  String pay(String amount) => 'Pay $amount';
  String payment(String method) => 'Payment: $method';
  String totalAmount(String amount) => 'Total: $amount';
  String quantityPrice(int quantity, String price) {
    return 'Qty $quantity × $price';
  }

  String productName(Product product) => product.name;

  String paymentName(PaymentMethod method) {
    if (method == PaymentMethod.cod) {
      return cod;
    }
    return upi;
  }

  String statusName(OrderStatus status) {
    if (status == OrderStatus.placed) {
      return statusPlaced;
    }
    if (status == OrderStatus.processing) {
      return statusProcessing;
    }
    return statusDelivered;
  }

  Map<String, String> get categories => const {
    'All': 'All',
    'festival': 'Festival Wear',
    'electronics': 'Electronics',
    'home': 'Pooja & Kitchen',
  };

  Map<String, String> get productNames => const {};
}
