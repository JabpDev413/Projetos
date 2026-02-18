import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';

class EmployeeHomeRepository {
  final RestClient restClient;
  EmployeeHomeRepository({required this.restClient});

  Future<List<PedidosProPrestadorModel>> buscarPedidosProPrestador() async {
    try {
      final response = await restClient.auth.get('/prestador/buscar/pedidos');
      return response.data
          .map<PedidosProPrestadorModel>(
            (e) => PedidosProPrestadorModel.fromMap(e),
          )
          .toList();
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<void> aceitarPedido(int idPedido) async {
    try {
      await restClient.auth.get(
        '/prestador/aceitar/pedido',
        queryParameters: {'idPedido': idPedido},
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
