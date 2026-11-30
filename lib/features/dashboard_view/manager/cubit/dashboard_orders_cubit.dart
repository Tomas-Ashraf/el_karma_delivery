import 'dart:async';
import 'dart:developer' show log;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:el_karma_delivery/features/dashboard_view/models/dashboard_models.dart';
import 'package:el_karma_delivery/features/dashboard_view/repos/dashboard_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_orders_state.dart';

class DashboardOrdersCubit extends Cubit<DashboardOrdersState> {
  DashboardOrdersCubit({DashboardRepo? repo})
    : _repo = repo ?? DashboardRepo(),
      super(DashboardOrdersLoading());

  final DashboardRepo _repo;
  StreamSubscription<DashboardData>? _sub;

  void start({bool silent = false}) {
    _sub?.cancel();
    if (!silent) emit(DashboardOrdersLoading());

    _sub = _repo.watch().listen(
      (data) {
        if (!isClosed) emit(DashboardOrdersSuccess(data));
      },
      onError: (Object e) {
        log('Dashboard stream failed: $e');
        if (isClosed) return;
        emit(
          DashboardOrdersFailure(
            e is FirebaseException && e.code == 'unavailable'
                ? 'error.no_internet'
                : 'dashboard.load_failed',
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
