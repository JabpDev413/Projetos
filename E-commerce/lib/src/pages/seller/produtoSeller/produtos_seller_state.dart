// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_responde.dart';

enum ProdutosSellerStatus { initial, loading, loaded, success, failure }

class ProdutosSellerState {
  final ProdutosSellerStatus status;
  final String? errorMessage;
  final List<ProdutoSellerResponde> produtos;

  ProdutosSellerState.initial()
    : status = ProdutosSellerStatus.initial,
      errorMessage = null,
      produtos = [];

  ProdutosSellerState({
    required this.status,
    this.errorMessage,
    required this.produtos,
  });

  ProdutosSellerState copyWith({
    ProdutosSellerStatus? status,
    String? errorMessage,
    List<ProdutoSellerResponde>? produtos,
  }) {
    return ProdutosSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      produtos: produtos ?? [],
    );
  }

  List<Object?> get props => [status, errorMessage, produtos];
}
