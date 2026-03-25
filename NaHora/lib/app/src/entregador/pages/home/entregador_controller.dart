import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_repository.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_state.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_finalizar.dart';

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

  Future<bool> aceitarEntrega(List<int> idsPedidos) async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      await _repository.aceitarEntrega(idsPedidos);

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

  Future<bool> recusarEntrega(List<int> idsPedidos) async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      await _repository.recusarEntrega(idsPedidos);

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

  Future<void> pedidosAceitos() async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      final response = await _repository.pedidosAceitos();

      emit(
        state.copyWith(
          status: EntregadorStatus.loaded,
          pedidosAceitos: response,
        ),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: EntregadorStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<void> pedidosEmROta() async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      final response = await _repository.pedidosEmRota();

      emit(
        state.copyWith(
          status: EntregadorStatus.loaded,
          pedidosEmRota: response,
        ),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: EntregadorStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<void> pedidosTotais() async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      final response = await _repository.pedidosTotais();

      emit(state.copyWith(status: EntregadorStatus.loaded, totais: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: EntregadorStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<bool> liberarPedidos(List<int> idsPedidos) async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      await _repository.liberarPedidos(idsPedidos);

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

  Future<bool> entregarPedido(EntregadorPedidoFinalizar pedido) async {
    try {
      emit(state.copyWith(status: EntregadorStatus.loading));

      await _repository.entregarPedido(pedido);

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
