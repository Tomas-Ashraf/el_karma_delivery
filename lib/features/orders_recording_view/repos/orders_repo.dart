import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:el_karma_delivery/constants.dart';
import 'package:el_karma_delivery/features/orders_recording_view/models/delivery_man.dart';
import 'package:el_karma_delivery/features/orders_recording_view/models/new_order.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrdersRepo {
  OrdersRepo({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _db = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  Future<List<DeliveryMan>> getDeliveryMen() async {
    final snapshot = await _db.collection(kUsersCollection).get();

    final men = <DeliveryMan>[];
    for (final doc in snapshot.docs) {
      final data = doc.data();
      final job = ((data['job'] as String?) ?? '').trim().toLowerCase();
      final status = ((data['status'] as String?) ?? '').trim().toLowerCase();
      if (job != kDeliveryJob || status == 'inactive') continue;
      men.add(DeliveryMan(id: doc.id, name: (data['name'] as String?) ?? ''));
    }
    men.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return men;
  }

  Future<void> addOrder(NewOrder order) async {
    final prefs = await SharedPreferences.getInstance();
    final cashierName = prefs.getString('userName');

    await _db
        .collection(kCurrentOrdersCollection)
        .add(
          order.toMap(
            createdBy: _auth.currentUser?.uid,
            createdByName: (cashierName == null || cashierName.isEmpty)
                ? null
                : cashierName,
          ),
        );
  }
}
