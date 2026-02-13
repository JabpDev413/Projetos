import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/models/client_pedidos_response.dart';

class ClientPedidosRepository {
  final RestClient restClient;
  ClientPedidosRepository({required this.restClient});

  Future<List<ClientPedidosResponse>> buscarPedidosCliente(
    String status,
  ) async {
    try {
      final response = await restClient.auth.get(
        '/user/cliente/search/services',
        queryParameters: {'status': status},
      );
      return List<ClientPedidosResponse>.from(
        response.data.map((item) => ClientPedidosResponse.fromMap(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<void> cancelarPedidoServico(int idPedido) async {
    try {
      await restClient.auth.delete(
        '/user/cliente/cancelar/services',
        queryParameters: {'idPedido': idPedido},
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
