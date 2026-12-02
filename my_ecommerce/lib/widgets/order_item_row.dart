import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../core/theme.dart';
import '../models/cart_item.dart';
import 'product_image.dart';

class OrderItemRow extends StatelessWidget {
  const OrderItemRow({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    const strings = EnglishStrings();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          ProductImage(path: item.product.image, width: 52, height: 52),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.productName(item.product),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  strings.quantityPrice(
                    item.quantity,
                    strings.formatRupees(item.product.price),
                  ),
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            strings.formatRupees(item.lineTotal),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
