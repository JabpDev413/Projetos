import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_repository.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_state.dart';

class EmployeeServicosController extends Cubit<EmployeeServicosState> {
  final EmployeeServicosRepository _repository;

  EmployeeServicosController(this._repository)
    : super(EmployeeServicosInitial());

  Future<List<PedidosProPrestadorModel>> buscarPedidosProPrestador() async {
    try {
      emit(EmployeeServicosLoading());
      final response = await _repository.buscarPedidosProPrestador();

      emit(EmployeeServicosLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(EmployeeServicosFailure(errorMessage: e.message));
      return [];
    }
  }
}
