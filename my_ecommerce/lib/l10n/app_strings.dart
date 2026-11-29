import '../models/order.dart';
import '../models/product.dart';

enum AppLanguage {
  english('en', 'English'),
  telugu('te', 'తెలుగు');

  const AppLanguage(this.code, this.nativeName);

  final String code;

  /// Shown on the selector, always in its own script.
  final String nativeName;
}

/// All user-facing text. A string missing from either language will not compile.
abstract class AppStrings {
  const AppStrings();

  static AppStrings of(AppLanguage language) => switch (language) {
    AppLanguage.english => const EnglishStrings(),
    AppLanguage.telugu => const TeluguStrings(),
  };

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

class TeluguStrings extends AppStrings {
  const TeluguStrings();

  @override
  String get appFirst => 'నా ';
  @override
  String get appSecond => 'ఈ-కామర్స్';
  @override
  String get home => 'హోమ్';
  @override
  String get cart => 'కార్ట్';
  @override
  String get myOrders => 'నా ఆర్డర్లు';
  @override
  String get searchHint => '"కుర్తీ", "మసాలా", "ఇయర్‌ఫోన్స్" వెతకండి…';
  @override
  String get noProducts => 'ఉత్పత్తులు ఏవీ దొరకలేదు';
  @override
  String get addToCart => 'కార్ట్‌లో చేర్చు';
  @override
  String get remove => 'తొలగించు';
  @override
  String get decrease => 'సంఖ్య తగ్గించు';
  @override
  String get increase => 'సంఖ్య పెంచు';
  @override
  String get yourCart => 'మీ కార్ట్';
  @override
  String get cartEmpty => 'మీ కార్ట్ ఖాళీగా ఉంది';
  @override
  String get subtotal => 'ఉప మొత్తం';
  @override
  String get delivery => 'డెలివరీ';
  @override
  String get free => 'ఉచితం';
  @override
  String get total => 'మొత్తం';
  @override
  String get proceedToCheckout => 'చెక్అవుట్‌కు వెళ్ళండి';
  @override
  String get checkout => 'చెక్అవుట్';
  @override
  String get totalPayable => 'చెల్లించవలసిన మొత్తం';
  @override
  String get homeAddress => 'ఇంటి చిరునామా (నమూనా)';
  @override
  String get address => 'హనుమాన్ మందిరం దగ్గర, సెక్టార్ 4';
  @override
  String get streetAddress => 'వీధి చిరునామా';
  @override
  String get state => 'రాష్ట్రం';
  @override
  String get city => 'నగరం';
  @override
  String get pinCode => 'పిన్ కోడ్';
  @override
  String get phoneNumber => 'ఫోన్ నంబర్';
  @override
  String get invalidPhoneNumber =>
      'సరైన 10 అంకెల భారతీయ ఫోన్ నంబర్ నమోదు చేయండి';
  @override
  String get enterAddressDetails => 'పూర్తి చిరునామా వివరాలు నమోదు చేయండి';
  @override
  String get paymentMethod => 'చెల్లింపు విధానం';
  @override
  String get confirmOrder => 'ఆర్డర్ నిర్ధారించండి';
  @override
  String get cod => 'డెలివరీ సమయంలో నగదు (COD)';
  @override
  String get upi => 'యూపీఐ చెల్లింపు (డెమో)';
  @override
  String get noRealMoney => 'నిజమైన డబ్బు ఏదీ వసూలు చేయబడదు.';
  @override
  String get upiId => 'యూపీఐ ఐడీ';
  @override
  String get invalidUpi => 'సరైన యూపీఐ ఐడీ ఇవ్వండి, ఉదా: name@bank';
  @override
  String get simulating => 'చెల్లింపు అనుకరణ జరుగుతోంది…';
  @override
  String get cancel => 'రద్దు చేయి';
  @override
  String get orderSuccess => 'ఆర్డర్ విజయవంతమైంది!';
  @override
  String get orderConfirmed => 'మీ ఆర్డర్ ఖరారైంది.';
  @override
  String get orderId => 'ఆర్డర్ ఐడీ';
  @override
  String get thankYou => 'ధన్యవాదాలు';
  @override
  String get continueShopping => 'షాపింగ్ కొనసాగించండి';
  @override
  String get noOrders => 'ఇంకా ఆర్డర్లు లేవు';
  @override
  String get viewDetails => 'వివరాలు చూడండి ›';
  @override
  String get orderDetails => 'ఆర్డర్ వివరాలు';
  @override
  String get whereIsOrder => 'మీ ఆర్డర్ ఎక్కడ ఉంది?';
  @override
  String get items => 'వస్తువులు';
  @override
  String get statusPlaced => 'ఆర్డర్ చేయబడింది';
  @override
  String get statusProcessing => 'ప్రాసెస్ అవుతోంది';
  @override
  String get statusDelivered => 'డెలివరీ అయింది';
  @override
  String pay(String amount) => '$amount చెల్లించండి';
  @override
  String payment(String method) => 'చెల్లింపు: $method';
  @override
  String deliverTo(String place) => 'డెలివరీ చిరునామా: $place';
  @override
  String placedOn(String date) => 'ఆర్డర్ చేసిన తేదీ: $date';
  @override
  String totalAmount(String amount) => 'మొత్తం: $amount';
  @override
  String quantityPrice(int quantity, String price) =>
      'సంఖ్య $quantity × $price';
  @override
  List<String> get months => const [
    'జన',
    'ఫిబ్ర',
    'మార్చి',
    'ఏప్రి',
    'మే',
    'జూన్',
    'జులై',
    'ఆగ',
    'సెప్టెం',
    'అక్టో',
    'నవం',
    'డిసెం',
  ];
  @override
  Map<String, String> get categories => const {
    'All': 'అన్నీ',
    'festival': 'పండుగ దుస్తులు',
    'electronics': 'ఎలక్ట్రానిక్స్',
    'home': 'పూజ & వంటగది',
  };
  @override
  Map<String, String> get productNames => const {
    'p1': 'పండుగ పూజా పళ్ళెం',
    'p2': 'ఎంబ్రాయిడరీ జుత్తీలు',
    'p3': 'క్లాసిక్ స్నీకర్లు',
    'p4': 'బ్లూటూత్ స్పీకర్',
    'p5': 'వైర్‌లెస్ హెడ్‌ఫోన్లు',
    'p6': 'వైర్డ్ ఇయర్‌ఫోన్లు',
    'p7': 'కాటన్ కుర్తీ',
    'p8': 'గరం మసాలా బాక్స్',
  };
}
