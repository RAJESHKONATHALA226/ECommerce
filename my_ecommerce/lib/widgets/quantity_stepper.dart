import 'package:material_ui/material_ui.dart';

import '../state/app_scope.dart';
import '../core/theme.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int quantity;

  /// A null callback disables that button.
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(
          Icons.remove,
          AppColors.yellow,
          AppColors.blue,
          strings.decrease,
          onDecrement,
        ),
        SizedBox(
          width: 36,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
        _button(
          Icons.add,
          AppColors.blue,
          AppColors.white,
          strings.increase,
          onIncrement,
        ),
      ],
    );
  }

  Widget _button(
    IconData icon,
    Color color,
    Color foregroundColor,
    String tooltip,
    VoidCallback? onPressed,
  ) {
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 18),
      constraints: const BoxConstraints.tightFor(width: 36, height: 36),
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        backgroundColor: color,
        foregroundColor: foregroundColor,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
