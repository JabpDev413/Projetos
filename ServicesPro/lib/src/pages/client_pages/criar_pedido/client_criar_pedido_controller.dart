import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/models/categorias_model.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_repository.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_state.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/models/cliente_pedido_servico.dart';

class ClientCriarPedidoController extends Cubit<ClientCriarPedidoState> {
  final ClientCriarPedidoRepository _repository;

  ClientCriarPedidoController(this._repository)
    : super(ClientCriarPedidoInitial());

  Future<List<CategoriasModel>> buscarCategorias() async {
    try {
      emit(ClientCriarPedidoLoading());
      final response = await _repository.buscarCategorias();

      emit(ClientCriarPedidoLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ClientCriarPedidoFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<void> salvarPedidoServico(ClientePedidoServico body) async {
    try {
      emit(ClientCriarPedidoLoading());
      await _repository.salvarPedidoServico(body);

      emit(ClientCriarPedidoSuccess());
    } on RepositoryException catch (e) {
      emit(ClientCriarPedidoFailure(errorMessage: e.message));
    }
  }
}
