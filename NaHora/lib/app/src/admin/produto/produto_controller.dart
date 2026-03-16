import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/produto/models/adm_produto_request.dart';
import 'package:nahora/app/src/admin/produto/models/adm_promocao_request.dart';
import 'package:nahora/app/src/admin/produto/produto_repository.dart';
import 'package:nahora/app/src/admin/produto/produto_state.dart';

class ProdutoController extends Cubit<ProdutosState> {
  final ProdutoRepository _repository;
  ProdutoController(this._repository) : super(ProdutosState.initial());

  Future<void> listarProdutosCategorias() async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      final response = await _repository.listarProdutosCategorias();

      emit(state.copyWith(status: ProdutosStatus.loaded, itens: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
    }
  }

  Future<bool> incluirProduto(AdmProdutoRequest request) async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      await _repository.incluirProduto(request);

      emit(state.copyWith(status: ProdutosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
      return false;
    }
  }

  Future<bool> inativarPromocao(AdmPromocaoRequest request) async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      await _repository.inativarPromocao(request);

      emit(state.copyWith(status: ProdutosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
      return false;
    }
  }

  Future<bool> editarProduto(AdmProdutoRequest request) async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      await _repository.editarProduto(request);

      emit(state.copyWith(status: ProdutosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
      return false;
    }
  }

  Future<bool> inativarProduto(int produtoId) async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      await _repository.inativarProduto(produtoId);

      emit(state.copyWith(status: ProdutosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
      return false;
    }
  }

  Future<bool> deletarProduto(int produtoId) async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      await _repository.deletarProduto(produtoId);

      emit(state.copyWith(status: ProdutosStatus.success));
      return true;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
      return false;
    }
  }
}
