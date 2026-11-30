part of 'dashboard_orders_cubit.dart';

sealed class DashboardOrdersState {}

final class DashboardOrdersLoading extends DashboardOrdersState {}

final class DashboardOrdersSuccess extends DashboardOrdersState {
  DashboardOrdersSuccess(this.data);

  final DashboardData data;
}

final class DashboardOrdersFailure extends DashboardOrdersState {
  DashboardOrdersFailure(this.errorMessage);

  final String errorMessage;
}
