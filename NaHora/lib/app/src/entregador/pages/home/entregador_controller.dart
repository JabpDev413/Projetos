import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_repository.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_state.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';

class EntregadorController extends Cubit<EntregadorState> {
  final EntregadorRepository _repository;
  EntregadorController(this._repository) : super(EntregadorState.initial());
  List<EntregadorPedidoResponse> pedido = [];
  Future<void> listarPedidos(int pedidoId) async {
    try {
      emit(
        state.copyWith(
          status: EntregadorStatus.loading,
          pedidos: state.pedidos,
        ),
      );

      final response = await _repository.listarPedidos(pedidoId);

      pedido.add(response);

      emit(state.copyWith(status: EntregadorStatus.loaded, pedidos: pedido));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: EntregadorStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<bool> aceitarEntrega(int pedidoId) async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      await _repository.aceitarEntrega(pedidoId);

      emit(state.copyWith(status: EntregadorStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: EntregadorStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }
}
