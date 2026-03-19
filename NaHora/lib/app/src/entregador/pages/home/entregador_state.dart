import 'package:match/match.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';

part 'entregador_state.g.dart';

@match
enum EntregadorStatus { initial, loading, loaded, refresh, failure, success }

class EntregadorState {
  final EntregadorStatus status;
  final String? errorMessage;
  final List<EntregadorPedidoResponse>? pedidos;

  EntregadorState.initial()
    : status = EntregadorStatus.initial,
      errorMessage = null,
      pedidos = [];

  EntregadorState({required this.status, this.errorMessage, this.pedidos});

  EntregadorState copyWith({
    EntregadorStatus? status,
    String? errorMessage,
    List<EntregadorPedidoResponse>? pedidos,
  }) {
    return EntregadorState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pedidos: pedidos ?? this.pedidos,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, pedidos];
  }
}
