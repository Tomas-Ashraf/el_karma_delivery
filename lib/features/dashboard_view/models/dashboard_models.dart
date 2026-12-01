import 'package:el_karma_delivery/features/current_orders_view/models/order_item.dart';

class DashboardData {
  const DashboardData({
    required this.createdToday,
    required this.finishedToday,
    required this.currentOrders,
  });

  final int createdToday;

  final int finishedToday;

  final List<OrderItem> currentOrders;

  int get currentCount => currentOrders.length;

  double get amountToCollect =>
      currentOrders.fold(0.0, (sum, o) => sum + o.amount);
}
