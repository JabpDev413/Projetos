import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_repository.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_state.dart';

class PedidosController extends Cubit<PedidosState> {
  final PedidosRepository _pedidosRepository;

  PedidosController(this._pedidosRepository) : super(PedidosInitial());

  Future<List<Map<String, dynamic>>> buscaNrPedido(String mesa) async {
    try {
      emit(PedidosLoading());

      final response = await _pedidosRepository.buscaNrPedido(mesa);

      emit(PedidosLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(PedidosFailure(errorMessage: e.message));
      return [];
    }
  }
}
