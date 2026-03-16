import 'package:match/match.dart';
import 'package:nahora/app/src/admin/models/adm_produtos_categorias.dart';

part 'produto_state.g.dart';

@match
enum ProdutosStatus { initial, loading, loaded, refresh, failure, success }

class ProdutosState {
  final ProdutosStatus status;
  final String? errorMessage;
  final AdmProdutosCategorias? itens;

  ProdutosState.initial()
    : status = ProdutosStatus.initial,
      errorMessage = null,
      itens = AdmProdutosCategorias();

  ProdutosState({required this.status, this.errorMessage, this.itens});

  ProdutosState copyWith({
    ProdutosStatus? status,
    String? errorMessage,
    AdmProdutosCategorias? itens,
  }) {
    return ProdutosState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      itens: itens ?? this.itens,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, itens];
  }
}
