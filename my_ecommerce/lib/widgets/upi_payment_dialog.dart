import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/formatters.dart';
import '../state/app_scope.dart';

/// Simulated UPI payment. Returns true on "success"; no money is moved.
class UpiPaymentDialog extends StatefulWidget {
  const UpiPaymentDialog({super.key, required this.amount});

  final int amount;

  @override
  State<UpiPaymentDialog> createState() => _UpiPaymentDialogState();
}

class _UpiPaymentDialogState extends State<UpiPaymentDialog> {
  static final _upiPattern = RegExp(r'^[\w.\-]{2,}@[a-zA-Z]{2,}$');

  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  Timer? _timer;
  bool _processing = false;

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _pay() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _processing = true);
    _timer = Timer(const Duration(seconds: 2), () {
      if (mounted) Navigator.of(context).pop(true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return PopScope(
      canPop: !_processing,
      child: AlertDialog(
        scrollable: true,
        title: Text(strings.upi),
        content: _processing
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(strings.simulating),
                ],
              )
            : Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(strings.noRealMoney),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const ValueKey('upi_field'),
                      controller: _controller,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      decoration: InputDecoration(
                        labelText: strings.upiId,
                        hintText: 'name@bank',
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          _upiPattern.hasMatch(value?.trim() ?? '')
                              ? null
                              : strings.invalidUpi,
                      onFieldSubmitted: (_) => _pay(),
                    ),
                  ],
                ),
              ),
        actions: _processing
            ? null
            : [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(strings.cancel),
                ),
                FilledButton(
                  onPressed: _pay,
                  child: Text(strings.pay(formatRupees(widget.amount))),
                ),
              ],
      ),
    );
  }
}
