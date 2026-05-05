// ignore_for_file: use_build_context_synchronously
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PedidosSellerController extends Cubit<PedidosSellerState> {
  final PedidosSellerRepository repository;
  PedidosSellerController(this.repository)
    : super(PedidosSellerState.initial());

  Future<void> findOrdersSeller() async {
    emit(state.copyWith(status: PedidosSellerStatus.loading));
    try {
      final response = await repository.findOrdersSeller();
      emit(
        state.copyWith(
          status: PedidosSellerStatus.loaded,
          pedidosList: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PedidosSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> sendOrderToUser(int orderId, String orderNumber) async {
    emit(state.copyWith(status: PedidosSellerStatus.loading));
    try {
      await repository.sendOrderToUser(orderId, orderNumber);
      emit(state.copyWith(status: PedidosSellerStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: PedidosSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
