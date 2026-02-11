import 'package:dio/dio.dart';
import 'package:innamorato/core/exceptions/create_exception.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/core/rest_client/rest_client.dart';

class HomeRepository {
  final RestClient restClient;
  HomeRepository({required this.restClient});

  Future<List<Map<String, dynamic>>> buscarPedidos() async {
    try {
      final response = await restClient.unauth.get('/cardapio/buscar/pedidos');
      return List<Map<String, dynamic>>.from(
        response.data.map((item) => Map<String, dynamic>.from(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<bool> cancelarPedido(int nrPedido, String mesa) async {
    try {
      final response = await restClient.unauth.get(
        '/cardapio/cancelar/pedido',
        queryParameters: {'nrPedido': nrPedido, 'mesa': mesa},
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<bool> entregarPedido(int nrPedido, String mesa) async {
    try {
      final response = await restClient.unauth.get(
        '/cardapio/entregar/pedido',
        queryParameters: {'nrPedido': nrPedido, 'mesa': mesa},
      );
      if (response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
