/// Formats whole rupees with Indian digit grouping: 123456 -> ₹1,23,456.
String formatRupees(int amount) {
  final digits = amount.abs().toString();
  var result = digits;
  if (digits.length > 3) {
    var head = digits.substring(0, digits.length - 3);
    final tail = digits.substring(digits.length - 3);
    final groups = <String>[];
    while (head.length > 2) {
      groups.insert(0, head.substring(head.length - 2));
      head = head.substring(0, head.length - 2);
    }
    groups.insert(0, head);
    result = '${groups.join(',')},$tail';
  }
  return '${amount < 0 ? '-' : ''}₹$result';
}
