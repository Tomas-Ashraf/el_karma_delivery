import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:el_karma_delivery/constants.dart';
import 'package:el_karma_delivery/features/current_orders_view/models/order_item.dart';
import 'package:el_karma_delivery/features/dashboard_view/models/dashboard_models.dart';

class DashboardRepo {
  DashboardRepo({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  Stream<DashboardData> watch() {
    return _db
        .collection(kCurrentOrdersCollection)
        .orderBy('created_at', descending: true)
        .snapshots()
        .asyncMap((snapshot) async {
          final now = DateTime.now();
          final start = DateTime(now.year, now.month, now.day);
          final end = DateTime(now.year, now.month, now.day + 1);

          final current = [
            for (final doc in snapshot.docs)
              OrderItem.fromDocument(doc.id, doc.data()),
          ];

          final finished = _db.collection(kFinishedOrdersCollection);
          final counts = await Future.wait([
            finished
                .where(
                  'created_at',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(start),
                )
                .count()
                .get(),
            finished
                .where(
                  'finished_at',
                  isGreaterThanOrEqualTo: Timestamp.fromDate(start),
                )
                .where('finished_at', isLessThan: Timestamp.fromDate(end))
                .count()
                .get(),
          ]);

          final createdCurrent = current
              .where((o) => !o.createdAt.isBefore(start))
              .length;

          return DashboardData(
            createdToday: createdCurrent + (counts[0].count ?? 0),
            finishedToday: counts[1].count ?? 0,
            currentOrders: current,
          );
        });
  }
}
