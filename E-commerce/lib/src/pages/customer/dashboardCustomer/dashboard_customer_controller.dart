// ignore_for_file: use_build_context_synchronously
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_repository.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardCustomerController extends Cubit<DashboardCustomerState> {
  final DashboardCustomerRepository repository;
  DashboardCustomerController(this.repository)
    : super(DashboardCustomerState.initial());

  Future<void> findProductsToCustomer() async {
    emit(state.copyWith(status: DashboardCustomerStatus.loading));
    try {
      final response = await repository.findProductsToCustomer();
      emit(
        state.copyWith(
          status: DashboardCustomerStatus.loaded,
          productsList: response,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DashboardCustomerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
