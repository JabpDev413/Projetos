import 'package:dio/dio.dart';
import 'package:innamoratoapp/core/exceptions/create_exception.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/core/rest_client/rest_client.dart';

class HomeRepository {
  final RestClient restClient;
  HomeRepository({required this.restClient});

  Future<List<Map<String, dynamic>>> buscarModalidades() async {
    try {
      final response = await restClient.unauth.get(
        '/cliente/buscar/modalidades',
      );
      return List<Map<String, dynamic>>.from(
        response.data.map((item) => Map<String, dynamic>.from(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<List<Map<String, dynamic>>> buscarProdutosModalidade(
    int idModalidade,
  ) async {
    try {
      final response = await restClient.unauth.get(
        '/cliente/buscar/produtos/modalidade',
        queryParameters: {'idModalidade': idModalidade},
      );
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
