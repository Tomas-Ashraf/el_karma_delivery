import 'package:el_karma_delivery/core/utils/app_localization/app_localizations.dart';
import 'package:el_karma_delivery/core/utils/app_router.dart';
import 'package:el_karma_delivery/core/utils/styles.dart';
import 'package:el_karma_delivery/features/dashboard_view/manager/cubit/dashboard_orders_cubit.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/widgets/current_order_item.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/widgets/dashboard_header_widget.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/widgets/section_tile_widget.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/widgets/stats_grid_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  static const _currentLimit = 100;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    const maxContentWidth = 900.0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
        child: RefreshIndicator(
          onRefresh: () async =>
              context.read<DashboardOrdersCubit>().start(silent: true),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: screenSize.width * 0.05,
              vertical: screenSize.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DashboardHeaderWidget(),
                SizedBox(height: screenSize.height * 0.03),
                BlocBuilder<DashboardOrdersCubit, DashboardOrdersState>(
                  builder: (context, state) {
                    if (state is DashboardOrdersSuccess) {
                      final data = state.data;
                      final current = data.currentOrders;
                      final visible = current.take(_currentLimit).toList();

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionTitleWidget(
                            context.tr('dashboard.today_summary'),
                          ),
                          const SizedBox(height: 12),
                          StatsGrid(data: data),
                          SizedBox(height: screenSize.height * 0.03),
                          Row(
                            children: [
                              Expanded(
                                child: SectionTitleWidget(
                                  context.tr('dashboard.current_section'),
                                ),
                              ),
                              if (current.length > _currentLimit)
                                TextButton(
                                  onPressed: () => GoRouter.of(context)
                                      .pushNamed(AppRouter.kCurrentOrdersView),
                                  child: Text(context.tr('common.view_all')),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (visible.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Center(
                                child: Text(
                                  context.tr('orders.empty'),
                                  style: Styles.textStyle14,
                                ),
                              ),
                            )
                          else
                            for (final order in visible)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: CurrentOrderItem(order: order),
                              ),
                        ],
                      );
                    }

                    if (state is DashboardOrdersFailure) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 48),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                context.tr(state.errorMessage),
                                style: Styles.textStyle14,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              TextButton(
                                onPressed: () => context
                                    .read<DashboardOrdersCubit>()
                                    .start(),
                                child: Text(context.tr('common.retry')),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
