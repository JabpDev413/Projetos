// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/src/dto/response/seller_dashboard_response.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardSellerController extends Cubit<DashboardSellerState> {
  final DashboardSellerRepository repository;
  DashboardSellerController(this.repository)
    : super(DashboardSellerState.initial());

  Future<SellerDashboardResponse> findStoreDashboard(int dias) async {
    emit(state.copyWith(status: DashboardSellerStatus.loading));
    try {
      final response = await repository.findStoreDashboard(dias);

      emit(state.copyWith(status: DashboardSellerStatus.loaded));
      return response;
    } catch (e) {
      emit(
        state.copyWith(
          status: DashboardSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return SellerDashboardResponse(
        totalVendas: 0.0,
        ordensAtivas: 0,
        stockCount: 0,
        avaliacao: 0.0,
        salesDataDto: [],
        recentOrderDto: [],
      );
    }
  }
}
