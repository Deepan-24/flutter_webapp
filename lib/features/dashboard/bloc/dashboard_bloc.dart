import 'package:flutter_bloc/flutter_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<DashboardLoadRequested>((event, emit) async {
      emit(DashboardLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(DashboardLoaded({
        'Total Users': '12,450',
        'Revenue': '\$45,210',
        'Active Tasks': '142',
      }));
    });
  }
}
