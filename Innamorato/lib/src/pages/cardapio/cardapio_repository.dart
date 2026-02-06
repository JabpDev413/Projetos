import 'package:dio/dio.dart';
import 'package:innamorato/core/exceptions/create_exception.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/core/rest_client/rest_client.dart';

class CardapioRepository {
  final RestClient restClient;
  CardapioRepository({required this.restClient});

  Future<Map<String, dynamic>> registrarCardapio(String nome) async {
    try {
      final response = await restClient.unauth.get(
        '/cardapio/salvar',
        queryParameters: {"nome": nome},
      );
      return response.data;
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<List<Map<String, dynamic>>> busacrCardapio() async {
    try {
      final response = await restClient.unauth.get('/cardapio/buscar');
      return List<Map<String, dynamic>>.from(
        response.data.map((item) => Map<String, dynamic>.from(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
