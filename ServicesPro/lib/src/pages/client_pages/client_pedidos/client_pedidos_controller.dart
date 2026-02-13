import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_repository.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_state.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/models/client_pedidos_response.dart';

class ClientPedidosController extends Cubit<ClientPedidosState> {
  final ClientPedidosRepository _repository;

  ClientPedidosController(this._repository)
    : super(ClientPedidosStateInitial());

  Future<List<ClientPedidosResponse>> buscarPedidosCliente(
    String status,
  ) async {
    try {
      emit(ClientPedidosStateLoading());
      final response = await _repository.buscarPedidosCliente(status);

      emit(ClientPedidosStateLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ClientPedidosStateFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<void> cancelarPedidoServico(int idPedido) async {
    try {
      emit(ClientPedidosStateLoading());
      await _repository.cancelarPedidoServico(idPedido);

      emit(ClientPedidosStateLoaded());
    } on RepositoryException catch (e) {
      emit(ClientPedidosStateFailure(errorMessage: e.message));
    }
  }
}
