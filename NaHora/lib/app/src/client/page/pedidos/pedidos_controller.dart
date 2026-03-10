import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_repository.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_state.dart';

class PedidosController extends Cubit<PedidosState> {
  final PedidosRepository _repository;
  PedidosController(this._repository) : super(PedidosState.initial());

  Future<void> listarPedidos() async {
    try {
      emit(state.copyWith(status: PedidosStatus.loading));

      final response = await _repository.listarPedidos();

      emit(state.copyWith(status: PedidosStatus.loaded, pedidos: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: PedidosStatus.failure, errorMessage: e.message),
      );
    }
  }

  Future<void> marcarFavorito(int pedidoId) async {
    try {
      emit(state.copyWith(status: PedidosStatus.loading));

      await _repository.marcarFavorito(pedidoId);

      emit(state.copyWith(status: PedidosStatus.loaded));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: PedidosStatus.failure, errorMessage: e.message),
      );
    }
  }
}
