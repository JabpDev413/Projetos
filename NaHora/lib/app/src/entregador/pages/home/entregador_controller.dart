import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_repository.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_state.dart';

class EntregadorController extends Cubit<EntregadorState> {
  final EntregadorRepository _repository;
  EntregadorController(this._repository) : super(EntregadorState.initial());

  Future<void> listarPedidos(List<int> pedidoId) async {
    try {
      emit(
        state.copyWith(
          status: EntregadorStatus.loading,
          pedidos: state.pedidos,
        ),
      );

      final response = await _repository.listarPedidos(pedidoId);

      emit(state.copyWith(status: EntregadorStatus.loaded, pedidos: response));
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

  void setPedidos() {
    emit(state.copyWith(status: EntregadorStatus.loading));
    emit(state.copyWith(status: EntregadorStatus.loaded, pedidos: []));
  }
}
