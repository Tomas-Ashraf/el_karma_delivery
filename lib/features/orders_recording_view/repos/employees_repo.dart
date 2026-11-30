import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:el_karma_delivery/constants.dart';
import 'package:el_karma_delivery/features/orders_recording_view/models/employee_model.dart';

class EmployeeEmailExistsException implements Exception {
  const EmployeeEmailExistsException();
}

class DeviceIdExistsException implements Exception {
  const DeviceIdExistsException();
}

class EmployeesRepo {
  EmployeesRepo({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection(kUsersCollection);

  Future<List<EmployeeModel>> getEmployees() async {
    final snapshot = await _users.get();

    final employees = snapshot.docs
        .map((doc) => EmployeeModel.fromDocument(doc.id, doc.data()))
        .toList();

    employees.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    return employees;
  }
}
