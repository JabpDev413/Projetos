import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_repository.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_state.dart';

class PagamentosController extends Cubit<PagamentosState> {
  final PagamentosRepository _repository;
  PagamentosController(this._repository) : super(PagamentosState.initial());

  Future<void> listarMetodosPagamento() async {
    try {
      emit(state.copyWith(status: PagamentosStatus.loading));

      final response = await _repository.listarMetodosPagamento();

      emit(
        state.copyWith(status: PagamentosStatus.loaded, pagamentos: response),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentosStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<bool> incluirMetodoPagamento(String nome) async {
    try {
      emit(state.copyWith(status: PagamentosStatus.loading));

      await _repository.incluirMetodoPagamento(nome);

      emit(state.copyWith(status: PagamentosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentosStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }

  Future<bool> editarMetodoPagamento(String nome, int id) async {
    try {
      emit(state.copyWith(status: PagamentosStatus.loading));

      await _repository.editarMetodoPagamento(nome, id);

      emit(state.copyWith(status: PagamentosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentosStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }

  Future<bool> inativarMetodoPagamento(int id, bool ativo) async {
    try {
      emit(state.copyWith(status: PagamentosStatus.loading));

      await _repository.inativarMetodoPagamento(id, ativo);

      emit(state.copyWith(status: PagamentosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentosStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }
}
