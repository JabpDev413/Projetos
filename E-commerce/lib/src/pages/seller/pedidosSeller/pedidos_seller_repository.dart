// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';

class PedidosSellerRepository {
  final RestClient restClient;
  PedidosSellerRepository({required this.restClient});

  Future<List<SellerPedidosResponse>> findOrdersSeller() async {
    try {
      final response = await restClient.auth.dio.get(
        '/seller/findOrdersSeller',
      );
      return response.data
          .map<SellerPedidosResponse>((c) => SellerPedidosResponse.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<void> sendOrderToUser(int orderId, String orderNumber) async {
    try {
      await restClient.auth.dio.put(
        '/seller/sendOrderToUser',
        data: {'orderId': orderId, 'orderNumber': orderNumber},
      );
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
