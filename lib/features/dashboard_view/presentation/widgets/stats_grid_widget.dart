import 'package:el_karma_delivery/constants.dart';
import 'package:el_karma_delivery/core/utils/app_localization/app_localizations.dart';
import 'package:el_karma_delivery/core/utils/app_router.dart';
import 'package:el_karma_delivery/core/utils/money_format.dart';
import 'package:el_karma_delivery/features/dashboard_view/models/dashboard_models.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/widgets/stat_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StatsGrid extends StatelessWidget {
  const StatsGrid({super.key, required this.data});

  final DashboardData data;

  @override
  Widget build(BuildContext context) {
    const spacing = 12.0;
    final router = GoRouter.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 640 ? 4 : 2;
        final cardWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        final unit = context.tr('dashboard.orders_unit');

        final cards = <Widget>[
          StatCardWidget(
            icon: Icons.add_shopping_cart_rounded,
            label: context.tr('dashboard.orders_today'),
            value: '${data.createdToday}',
            subtitle: unit,
          ),
          StatCardWidget(
            icon: Icons.motorcycle_rounded,
            label: context.tr('dashboard.orders_current'),
            value: '${data.currentCount}',
            subtitle: unit,
            accentColor: warning,
            onTap: () => router.pushNamed(AppRouter.kCurrentOrdersView),
          ),
          StatCardWidget(
            icon: Icons.task_alt_rounded,
            label: context.tr('dashboard.orders_finished'),
            value: '${data.finishedToday}',
            subtitle: unit,
            accentColor: kBonusColor,
            onTap: () => router.pushNamed(AppRouter.kFinishedOrdersView),
          ),
          StatCardWidget(
            icon: Icons.payments_outlined,
            label: context.tr('dashboard.amount_to_collect'),
            value: formatAmount(context, data.amountToCollect),
            subtitle: context.tr('dashboard.amount_hint'),
          ),
        ];

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final card in cards) SizedBox(width: cardWidth, child: card),
          ],
        );
      },
    );
  }
}
