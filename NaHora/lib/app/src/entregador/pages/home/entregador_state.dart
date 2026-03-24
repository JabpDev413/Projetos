import 'package:match/match.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';
import 'package:nahora/app/src/entregador/pages/home/models/relatorios_totais_pedidos_entregador.dart';

part 'entregador_state.g.dart';

@match
enum EntregadorStatus { initial, loading, loaded, refresh, failure, success }

class EntregadorState {
  final EntregadorStatus status;
  final String? errorMessage;
  final List<EntregadorPedidoResponse>? pedidos;
  final List<EntregadorPedidoResponse>? pedidosAceitos;
  final List<EntregadorPedidoResponse>? pedidosEmRota;
  final RelatoriosTotaisPedidosEntregador? totais;

  EntregadorState.initial()
    : status = EntregadorStatus.initial,
      errorMessage = null,
      pedidos = [],
      pedidosAceitos = [],
      pedidosEmRota = [],
      totais = RelatoriosTotaisPedidosEntregador();

  EntregadorState({
    required this.status,
    this.errorMessage,
    this.pedidos,
    this.pedidosAceitos,
    this.pedidosEmRota,
    this.totais,
  });

  EntregadorState copyWith({
    EntregadorStatus? status,
    String? errorMessage,
    List<EntregadorPedidoResponse>? pedidos,
    List<EntregadorPedidoResponse>? pedidosAceitos,
    List<EntregadorPedidoResponse>? pedidosEmRota,
    RelatoriosTotaisPedidosEntregador? totais,
  }) {
    return EntregadorState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pedidos: pedidos ?? this.pedidos,
      pedidosAceitos: pedidosAceitos ?? this.pedidosAceitos,
      pedidosEmRota: pedidosEmRota ?? this.pedidosEmRota,
      totais: totais ?? this.totais,
    );
  }

  List<Object?> get props {
    return [
      status,
      errorMessage,
      pedidos,
      pedidosAceitos,
      pedidosEmRota,
      totais,
    ];
  }
}
