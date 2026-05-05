// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';

enum DashboardCustomerStatus { initial, loading, loaded, success, failure }

class DashboardCustomerState {
  final DashboardCustomerStatus status;
  final String? errorMessage;
  final List<CustomerDashboardResponse> productsList;

  DashboardCustomerState.initial()
    : status = DashboardCustomerStatus.initial,
      errorMessage = null,
      productsList = [];

  DashboardCustomerState({
    required this.status,
    this.errorMessage,
    required this.productsList,
  });

  DashboardCustomerState copyWith({
    DashboardCustomerStatus? status,
    String? errorMessage,
    List<CustomerDashboardResponse>? productsList,
  }) {
    return DashboardCustomerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      productsList: productsList ?? this.productsList,
    );
  }

  List<Object?> get props => [status, errorMessage, productsList];
}
