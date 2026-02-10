import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/src/models/response/response_cardapio_produto.dart';
import 'package:innamorato/src/pages/produto/produto_repository.dart';
import 'package:innamorato/src/pages/produto/produto_state.dart';

class ProdutoController extends Cubit<ProdutoState> {
  final ProdutoRepository _produtoRepository;

  ProdutoController(this._produtoRepository) : super(ProdutoInitial());

  Future<void> registrarProduto(ResponseCardapioProduto cardapioProduto) async {
    try {
      emit(ProdutoInitial());

      await _produtoRepository.registrarProduto(cardapioProduto);
      emit(ProdutoSuccess());
    } on RepositoryException catch (e) {
      emit(ProdutoFailure(errorMessage: e.message));
    }
  }

  Future<List<Map<String, dynamic>>> buscarProduto() async {
    try {
      emit(ProdutoInitial());

      final response = await _produtoRepository.buscarProdutos();

      emit(ProdutoLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ProdutoFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> buscarModalidade() async {
    try {
      emit(ProdutoInitial());

      final response = await _produtoRepository.busacrModalidade();

      emit(ProdutoLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ProdutoFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> buscarCardapio() async {
    try {
      emit(ProdutoInitial());

      final response = await _produtoRepository.busacrCardapio();

      emit(ProdutoLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ProdutoFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<bool> inativarProduto(int idProduto) async {
    try {
      emit(ProdutoInitial());

      final respons = await _produtoRepository.inativarProdutos(idProduto);

      emit(ProdutoLoaded());
      return respons;
    } on RepositoryException catch (e) {
      emit(ProdutoFailure(errorMessage: e.message));
      return false;
    }
  }
}
