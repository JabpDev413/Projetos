// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';

class DashboardCustomerRepository {
  final RestClient restClient;
  DashboardCustomerRepository({required this.restClient});

  Future<List<CustomerDashboardResponse>> findProductsToCustomer() async {
    try {
      final response = await restClient.auth.dio.get(
        '/customer/findProductsToCustomer',
      );
      return response.data
          .map<CustomerDashboardResponse>(
            (c) => CustomerDashboardResponse.fromMap(c),
          )
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
