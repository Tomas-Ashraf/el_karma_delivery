import 'package:el_karma_delivery/constants.dart';
import 'package:el_karma_delivery/core/utils/app_localization/app_localizations.dart';
import 'package:el_karma_delivery/core/utils/money_format.dart';
import 'package:el_karma_delivery/core/utils/time_format.dart';
import 'package:el_karma_delivery/features/current_orders_view/models/order_item.dart';
import 'package:flutter/material.dart';

class CurrentOrderItem extends StatelessWidget {
  const CurrentOrderItem({super.key, required this.order});

  final OrderItem order;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = TextStyle(fontSize: 12, color: colors.onSurfaceVariant);

    Widget line(IconData icon, String text) {
      return Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Row(
          children: [
            Icon(icon, size: 14, color: colors.onSurfaceVariant),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: muted,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: isDark ? Border.all(color: colors.outlineVariant) : null,
        boxShadow: isDark
            ? null
            : const [
                BoxShadow(
                  color: Color(0x0D000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kPrimaryBlue.withAlpha(31),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              size: 22,
              color: kPrimaryBlue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.reference,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                line(Icons.motorcycle_rounded, order.deliveryMan),
                line(
                  Icons.schedule_rounded,
                  formatDateTime(context, order.createdAt),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatAmount(context, order.amount),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: warning.withAlpha(31),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  context.tr('orders.status_pending'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: warning,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
