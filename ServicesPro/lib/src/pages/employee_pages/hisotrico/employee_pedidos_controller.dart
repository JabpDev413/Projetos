import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_repository.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_state.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/models/employee_pedidos_model.dart';

class EmployeePedidosController extends Cubit<EmployeePedidosState> {
  final EmployeePedidosRepository _repository;

  EmployeePedidosController(this._repository)
    : super(EmployeePedidosStateInitial());

  Future<List<EmployeePedidosModel>> buscarPedidosEmployeee(
    String status,
  ) async {
    try {
      emit(EmployeePedidosStateLoading());
      final response = await _repository.buscarPedidosCliente(status);

      emit(EmployeePedidosStateLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(EmployeePedidosStateFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<void> cancelarPedidoServico(int idPedido) async {
    try {
      emit(EmployeePedidosStateLoading());
      await _repository.cancelarPedidoServico(idPedido);

      emit(EmployeePedidosStateLoaded());
    } on RepositoryException catch (e) {
      emit(EmployeePedidosStateFailure(errorMessage: e.message));
    }
  }
}
