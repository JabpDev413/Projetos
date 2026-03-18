import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_repository.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_state.dart';

class NotificacaoController extends Cubit<NotificacaoState> {
  final NotificacaoRepository _repository;
  NotificacaoController(this._repository) : super(NotificacaoState.initial());

  Future<void> buscarNotificacoes() async {
    try {
      emit(state.copyWith(status: NotificacaoStatus.loading));

      final response = await _repository.buscarNotificacoes();

      emit(
        state.copyWith(
          status: NotificacaoStatus.loaded,
          notificacoes: response,
        ),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: NotificacaoStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<void> visualizarNotificacoes() async {
    try {
      emit(state.copyWith(status: NotificacaoStatus.loading));

      final response = await _repository.visualizarNotificacoes();

      emit(
        state.copyWith(
          status: NotificacaoStatus.success,
          notificacoes: response,
        ),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: NotificacaoStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<void> refresh() async {
    emit(state.copyWith(status: NotificacaoStatus.loading));

    final response = await _repository.buscarNotificacoes();

    emit(
      state.copyWith(status: NotificacaoStatus.loaded, notificacoes: response),
    );
  }
}
