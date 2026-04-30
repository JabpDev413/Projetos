// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';

enum PedidosSellerStatus { initial, loading, loaded, success, failure }

class PedidosSellerState {
  final PedidosSellerStatus status;
  final String? errorMessage;
  final List<SellerPedidosResponse> pedidosList;

  PedidosSellerState.initial()
    : status = PedidosSellerStatus.initial,
      errorMessage = null,
      pedidosList = [];

  PedidosSellerState({
    required this.status,
    this.errorMessage,
    required this.pedidosList,
  });

  PedidosSellerState copyWith({
    PedidosSellerStatus? status,
    String? errorMessage,
    List<SellerPedidosResponse>? pedidosList,
  }) {
    return PedidosSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pedidosList: pedidosList ?? this.pedidosList,
    );
  }

  List<Object?> get props => [status, errorMessage, pedidosList];
}
