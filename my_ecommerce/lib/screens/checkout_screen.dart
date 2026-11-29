import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../core/theme.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../state/app_scope.dart';
import '../widgets/app_card.dart';
import '../widgets/order_item_row.dart';
import '../widgets/payment_option_card.dart';
import '../widgets/price_row.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_title.dart';
import '../widgets/upi_payment_dialog.dart';
import 'order_success_screen.dart';

/// Screen 3: order summary and payment.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  PaymentMethod _method = PaymentMethod.cod;
  bool _submitting = false;

  /// Keeps the summary visible while the cart is cleared during navigation.
  List<CartItem>? _submittedItems;

  Future<void> _confirm() async {
    if (_submitting) return; // guards against double taps
    final state = AppScope.of(context);
    if (state.cartItems.isEmpty) return;
    setState(() => _submitting = true);

    if (_method == PaymentMethod.upi) {
      final paid = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => UpiPaymentDialog(amount: state.cartTotal),
      );
      if (!mounted) return;
      if (paid != true) {
        setState(() => _submitting = false);
        return;
      }
    }
    _submittedItems = state.cartItems;
    final order = await state.placeOrder(paymentMethod: _method, address: '');
    if (!mounted) return;
    // Keep only Home below, so Back cannot return to a finished checkout.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => OrderSuccessScreen(order: order)),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final strings = state.strings;
    final items = _submittedItems ?? state.cartItems;
    final total = items.fold<int>(0, (sum, item) => sum + item.lineTotal);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 20),
          children: [
            ScreenTitle(strings.checkout),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    child: Column(
                      children: [
                        for (final item in items) OrderItemRow(item: item),
                        const Divider(),
                        PriceRow(
                          label: strings.subtotal,
                          value: formatRupees(total),
                        ),
                        PriceRow(
                          label: strings.delivery,
                          value: strings.free,
                          valueColor: AppColors.blue,
                        ),
                        PriceRow(
                          label: strings.totalPayable,
                          value: formatRupees(total),
                          bold: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    strings.paymentMethod,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final method in PaymentMethod.values)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PaymentOptionCard(
                        key: ValueKey('pay_${method.name}'),
                        method: method,
                        selected: _method == method,
                        onTap: () {
                          if (!_submitting) setState(() => _method = method);
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: AppColors.paleSkyBlue,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryButton(
              key: const ValueKey('confirm_order'),
              label: '${strings.confirmOrder} • ${formatRupees(total)}',
              color: AppColors.blue,
              onPressed: _submitting || items.isEmpty ? null : _confirm,
            ),
          ),
        ),
      ),
    );
  }
}
