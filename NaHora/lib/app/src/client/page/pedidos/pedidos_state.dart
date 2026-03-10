import 'package:match/match.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';

part 'pedidos_state.g.dart';

@match
enum PedidosStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class PedidosState {
  final PedidosStatus status;
  final String? errorMessage;
  final List<PedidosModel>? pedidos;

  PedidosState.initial()
    : status = PedidosStatus.initial,
      errorMessage = null,
      pedidos = [];

  PedidosState({required this.status, this.errorMessage, this.pedidos});

  PedidosState copyWith({
    PedidosStatus? status,
    String? errorMessage,
    List<PedidosModel>? pedidos,
  }) {
    return PedidosState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pedidos: pedidos ?? this.pedidos,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, pedidos];
  }
}
