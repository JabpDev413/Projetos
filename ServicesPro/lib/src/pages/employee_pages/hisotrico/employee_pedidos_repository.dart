import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/models/employee_pedidos_model.dart';

class EmployeePedidosRepository {
  final RestClient restClient;
  EmployeePedidosRepository({required this.restClient});

  Future<List<EmployeePedidosModel>> buscarPedidosCliente(String status) async {
    try {
      final response = await restClient.auth.get(
        '/prestador/search/services',
        queryParameters: {'status': status},
      );
      return List<EmployeePedidosModel>.from(
        response.data.map((item) => EmployeePedidosModel.fromMap(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<void> cancelarPedidoServico(int idPedido) async {
    try {
      await restClient.auth.get(
        '/prestador/cancelar/services',
        queryParameters: {'idPedido': idPedido},
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
