import 'package:match/match.dart';
import 'package:nahora/app/src/admin/models/adm_produtos_categorias.dart';

part 'produto_state.g.dart';

@match
enum ProdutosStatus { initial, loading, loaded, refresh, failure, success }

class ProdutosState {
  final ProdutosStatus status;
  final String? errorMessage;
  final AdmProdutosCategorias? produtos;

  ProdutosState.initial()
    : status = ProdutosStatus.initial,
      errorMessage = null,
      produtos = AdmProdutosCategorias();

  ProdutosState({required this.status, this.errorMessage, this.produtos});

  ProdutosState copyWith({
    ProdutosStatus? status,
    String? errorMessage,
    AdmProdutosCategorias? produtos,
  }) {
    return ProdutosState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      produtos: produtos ?? this.produtos,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, produtos];
  }
}
