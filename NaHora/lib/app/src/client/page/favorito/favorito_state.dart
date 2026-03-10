import 'package:match/match.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';

part 'favorito_state.g.dart';

@match
enum FavoritoStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class FavoritoState {
  final FavoritoStatus status;
  final String? errorMessage;
  final List<PedidosModel>? favorito;

  FavoritoState.initial()
    : status = FavoritoStatus.initial,
      errorMessage = null,
      favorito = [];

  FavoritoState({required this.status, this.errorMessage, this.favorito});

  FavoritoState copyWith({
    FavoritoStatus? status,
    String? errorMessage,
    List<PedidosModel>? favorito,
  }) {
    return FavoritoState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      favorito: favorito ?? this.favorito,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, favorito];
  }
}
