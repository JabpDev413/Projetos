import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_request.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProdutosSellerController extends Cubit<ProdutosSellerState> {
  final ProdutosSellerRepository repository;
  ProdutosSellerController(this.repository)
    : super(ProdutosSellerState.initial());

  Future<void> addProducts(ProdutoSellerRequest body) async {
    emit(state.copyWith(status: ProdutosSellerStatus.loading, produtos: []));
    try {
      final products = await repository.addProduct(body);

      emit(
        state.copyWith(
          status: ProdutosSellerStatus.success,
          produtos: products,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProdutosSellerStatus.failure,
          errorMessage: e.toString(),
          produtos: [],
        ),
      );
    }
  }

  Future<void> findAllProducts() async {
    emit(state.copyWith(status: ProdutosSellerStatus.loading, produtos: []));
    try {
      final products = await repository.findAllProduct();

      emit(
        state.copyWith(status: ProdutosSellerStatus.loaded, produtos: products),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProdutosSellerStatus.failure,
          errorMessage: e.toString(),
          produtos: [],
        ),
      );
    }
  }

  Future<void> salvarlteracoes(ProdutoSellerRequest body) async {
    emit(state.copyWith(status: ProdutosSellerStatus.loading, produtos: []));
    try {
      final products = await repository.salvarlteracoes(body);

      emit(
        state.copyWith(
          status: ProdutosSellerStatus.success,
          produtos: products,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProdutosSellerStatus.failure,
          errorMessage: e.toString(),
          produtos: [],
        ),
      );
    }
  }

  Future<void> excluirProduto(int id) async {
    emit(state.copyWith(status: ProdutosSellerStatus.loading, produtos: []));
    try {
      final products = await repository.excluirProduto(id);

      emit(
        state.copyWith(
          status: ProdutosSellerStatus.success,
          produtos: products,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ProdutosSellerStatus.failure,
          errorMessage: e.toString(),
          produtos: [],
        ),
      );
    }
  }
}
