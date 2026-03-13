import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/produto/produto_repository.dart';
import 'package:nahora/app/src/admin/produto/produto_state.dart';

class ProdutoController extends Cubit<ProdutosState> {
  final ProdutoRepository _repository;
  ProdutoController(this._repository) : super(ProdutosState.initial());

  Future<void> listarProdutosCategorias() async {
    try {
      emit(state.copyWith(status: ProdutosStatus.loading));

      final response = await _repository.listarProdutosCategorias();

      emit(state.copyWith(status: ProdutosStatus.loaded, produtos: response));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: ProdutosStatus.failure, errorMessage: e.message),
      );
    }
  }
}
