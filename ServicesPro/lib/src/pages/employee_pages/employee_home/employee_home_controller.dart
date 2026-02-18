import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_repository.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_state.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';

class EmployeeHomeController extends Cubit<EmployeeHomeState> {
  final EmployeeHomeRepository _repository;

  EmployeeHomeController(this._repository) : super(EmployeeHomeInitial());

  Future<List<PedidosProPrestadorModel>> buscarPedidosProPrestador() async {
    try {
      emit(EmployeeHomeLoading());
      final response = await _repository.buscarPedidosProPrestador();

      emit(EmployeeHomeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(EmployeeHomeFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<void> aceitarPedido(int idPedido) async {
    try {
      emit(EmployeeHomeLoading());
      await _repository.aceitarPedido(idPedido);

      emit(EmployeeHomeSuccess());
    } on RepositoryException catch (e) {
      emit(EmployeeHomeFailure(errorMessage: e.message));
    }
  }
}
