import '../models/order.dart';
import '../models/product.dart';

enum AppLanguage {
  english('en', 'English');

  const AppLanguage(this.code, this.nativeName);

  final String code;

  /// Shown on the selector, always in its own script.
  final String nativeName;
}

/// All user-facing text. A string missing from either language will not compile.
abstract class AppStrings {
  const AppStrings();

  static AppStrings of(AppLanguage language) => const EnglishStrings();

  String get appFirst;
  String get appSecond;
  String get home;
  String get cart;
  String get myOrders;
  String get searchHint;
  String get noProducts;
  String get addToCart;
  String get remove;
  String get decrease;
  String get increase;
  String get yourCart;
  String get cartEmpty;
  String get subtotal;
  String get delivery;
  String get free;
  String get total;
  String get proceedToCheckout;
  String get checkout;
  String get totalPayable;
  String get homeAddress;
  String get address;
  String get streetAddress;
  String get state;
  String get city;
  String get pinCode;
  String get phoneNumber;
  String get invalidPhoneNumber;
  String get enterAddressDetails;
  String get paymentMethod;
  String get confirmOrder;
  String get cod;
  String get upi;
  String get noRealMoney;
  String get upiId;
  String get invalidUpi;
  String get simulating;
  String get cancel;
  String get orderSuccess;
  String get orderConfirmed;
  String get orderId;
  String get thankYou;
  String get continueShopping;
  String get noOrders;
  String get viewDetails;
  String get orderDetails;
  String get whereIsOrder;
  String get items;
  String get statusPlaced;
  String get statusProcessing;
  String get statusDelivered;
  String pay(String amount);
  String payment(String method);
  String deliverTo(String place);
  String placedOn(String date);
  String totalAmount(String amount);
  String quantityPrice(int quantity, String price);
  List<String> get months;
  Map<String, String> get categories;

  /// Product id -> translated name. Empty for English.
  Map<String, String> get productNames;

  String productName(Product product) =>
      productNames[product.id] ?? product.name;

  String paymentName(PaymentMethod method) => switch (method) {
    PaymentMethod.cod => cod,
    PaymentMethod.upi => upi,
  };

  String statusName(OrderStatus status) => switch (status) {
    OrderStatus.placed => statusPlaced,
    OrderStatus.processing => statusProcessing,
    OrderStatus.delivered => statusDelivered,
  };

  String date(DateTime value) =>
      '${value.day} ${months[value.month - 1]} ${value.year}';
}

class EnglishStrings extends AppStrings {
  const EnglishStrings();

  @override
  String get appFirst => 'MY';
  @override
  String get appSecond => 'Ecommerce';
  @override
  String get home => 'Home';
  @override
  String get cart => 'Cart';
  @override
  String get myOrders => 'My Orders';
  @override
  String get searchHint => 'Search "Kurti", "Masala" or "Earphones"…';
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
  @override
  String get checkout => 'Checkout';
  @override
  String get totalPayable => 'Total Payable';
  @override
  String get homeAddress => 'Home Address (sample)';
  @override
  String get address => 'Near Hanuman Mandir, Sector 4';
  @override
  String get streetAddress => 'Street address';
  @override
  String get state => 'State';
  @override
  String get city => 'City';
  @override
  String get pinCode => 'PIN code';
  @override
  String get phoneNumber => 'Phone number';
  @override
  String get invalidPhoneNumber => 'Enter a valid 10-digit Indian phone number';
  @override
  String get enterAddressDetails => 'Enter complete address details';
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
  @override
  String get statusPlaced => 'Placed';
  @override
  String get statusProcessing => 'Processing';
  @override
  String get statusDelivered => 'Delivered';
  @override
  String pay(String amount) => 'Pay $amount';
  @override
  String payment(String method) => 'Payment: $method';
  @override
  String deliverTo(String place) => 'Deliver to: $place';
  @override
  String placedOn(String date) => 'Placed on $date';
  @override
  String totalAmount(String amount) => 'Total: $amount';
  @override
  String quantityPrice(int quantity, String price) => 'Qty $quantity × $price';
  @override
  List<String> get months => const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  @override
  Map<String, String> get categories => const {
    'All': 'All',
    'festival': 'Festival Wear',
    'electronics': 'Electronics',
    'home': 'Pooja & Kitchen',
  };
  @override
  Map<String, String> get productNames => const {};
}
