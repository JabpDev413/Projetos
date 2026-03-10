import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_repository.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_state.dart';

class FavoritoController extends Cubit<FavoritoState> {
  final FavoritoRepository _repository;
  FavoritoController(this._repository) : super(FavoritoState.initial());

  Future<void> listarFavoritos() async {
    try {
      emit(state.copyWith(status: FavoritoStatus.loading));

      final response = await _repository.listarFavoritos();

      emit(state.copyWith(status: FavoritoStatus.loaded, favorito: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: FavoritoStatus.failure, errorMessage: e.message),
      );
    }
  }

  Future<void> marcarFavorito(int pedidoId) async {
    try {
      emit(state.copyWith(status: FavoritoStatus.loading));

      await _repository.marcarFavorito(pedidoId);

      emit(state.copyWith(status: FavoritoStatus.loaded));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: FavoritoStatus.failure, errorMessage: e.message),
      );
    }
  }

  Future<void> refazerPedido(int pedidoId) async {
    try {
      emit(state.copyWith(status: FavoritoStatus.loading));

      await _repository.refazerPedido(pedidoId);

      emit(state.copyWith(status: FavoritoStatus.success));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: FavoritoStatus.failure, errorMessage: e.message),
      );
    }
  }
}
