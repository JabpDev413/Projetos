// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/src/models/payment_method_model.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentSellerController extends Cubit<PaymentSellerState> {
  final PaymentSellerRepository repository;
  PaymentSellerController(this.repository)
    : super(PaymentSellerState.initial());

  Future<List<PaymentMethodModel>> findPaymentMethod() async {
    emit(state.copyWith(status: PaymentSellerStatus.loading));
    try {
      final response = await repository.findPaymentMethod();
      emit(state.copyWith(status: PaymentSellerStatus.loaded));
      return response;
    } catch (e) {
      emit(
        state.copyWith(
          status: PaymentSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return [];
    }
  }

  Future<List<PaymentMethodModel>> ativePaymentMethod(
    int id,
    bool ative,
  ) async {
    emit(state.copyWith(status: PaymentSellerStatus.loading));
    try {
      final response = await repository.ativePaymentMethod(id, ative);
      emit(state.copyWith(status: PaymentSellerStatus.success));
      return response;
    } catch (e) {
      emit(
        state.copyWith(
          status: PaymentSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return [];
    }
  }
}
