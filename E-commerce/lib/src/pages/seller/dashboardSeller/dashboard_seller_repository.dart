// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/seller_dashboard_response.dart';

class DashboardSellerRepository {
  final RestClient restClient;
  DashboardSellerRepository({required this.restClient});

  Future<SellerDashboardResponse> findStoreDashboard(int dias) async {
    try {
      final response = await restClient.auth.dio.get(
        '/seller/findStoreDashboard',
        queryParameters: {'dias': dias},
      );
      return SellerDashboardResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
