import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/categorias/categorias_repository.dart';
import 'package:nahora/app/src/admin/categorias/categorias_state.dart';

class CategoriasController extends Cubit<CategoriasState> {
  final CategoriasRepository _repository;
  CategoriasController(this._repository) : super(CategoriasState.initial());

  Future<void> listarCategorias() async {
    try {
      emit(state.copyWith(status: CategoriasStatus.loading));

      final response = await _repository.listarCategorias();

      emit(
        state.copyWith(status: CategoriasStatus.loaded, categorias: response),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: CategoriasStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<bool> incluirCategorias(String nome, String iconeSelecionado) async {
    try {
      emit(state.copyWith(status: CategoriasStatus.loading));

      await _repository.incluirCategorias(nome, iconeSelecionado);

      emit(state.copyWith(status: CategoriasStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: CategoriasStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }

  Future<bool> editarCategorias(
    String nome,
    int id,
    String iconeSelecionado,
  ) async {
    try {
      emit(state.copyWith(status: CategoriasStatus.loading));

      await _repository.editarCategorias(nome, id, iconeSelecionado);

      emit(state.copyWith(status: CategoriasStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: CategoriasStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }
}
