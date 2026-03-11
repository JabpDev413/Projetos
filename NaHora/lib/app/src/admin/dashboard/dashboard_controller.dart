import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_repository.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_state.dart';

class DashboardController extends Cubit<DashboardState> {
  final DashboardRepository _repository;
  DashboardController(this._repository) : super(DashboardState.initial());

  Future<void> listarPedidos() async {
    try {
      emit(state.copyWith(status: DashboardStatus.loading));

      final response = await _repository.listarPedidos();

      emit(state.copyWith(status: DashboardStatus.loaded, pedidos: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }
}
