import 'package:dio/dio.dart';
import 'package:innamoratoapp/core/exceptions/create_exception.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/core/rest_client/rest_client.dart';

class PedidosRepository {
  final RestClient restClient;
  PedidosRepository({required this.restClient});

  Future<List<Map<String, dynamic>>> buscaNrPedido() async {
    try {
      final response = await restClient.auth.get('/cliente/buscar/nrPedido');
      return List<Map<String, dynamic>>.from(
        response.data.map((item) => Map<String, dynamic>.from(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 ||
              e.response?.statusCode == 404 ||
              e.response?.statusCode == 400
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
