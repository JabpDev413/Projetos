import 'package:dio/dio.dart';
import 'package:innamorato/core/exceptions/create_exception.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/core/rest_client/rest_client.dart';
import 'package:innamorato/src/models/response/response_cardapio_produto.dart';

class ProdutoRepository {
  final RestClient restClient;
  ProdutoRepository({required this.restClient});

  Future<Map<String, dynamic>> registrarProduto(
    ResponseCardapioProduto cardapioProduto,
  ) async {
    try {
      final response = await restClient.unauth.post(
        '/cardapio/salvar/produto',
        data: cardapioProduto.toJson(),
      );
      return response.data;
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<List<Map<String, dynamic>>> buscarProdutos() async {
    try {
      final response = await restClient.unauth.get('/cardapio/buscar/produtos');
      return List<Map<String, dynamic>>.from(
        response.data.map((item) => Map<String, dynamic>.from(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<List<Map<String, dynamic>>> busacrModalidade() async {
    try {
      final response = await restClient.unauth.get(
        '/cardapio/buscar/modalidades',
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

  Future<bool> inativarProdutos(int idProduto) async {
    try {
      final response = await restClient.unauth.get(
        '/cardapio/inativar/produto',
        queryParameters: {"idProduto": idProduto},
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      e.response?.statusCode == 401 ||
              e.response?.statusCode == 400 ||
              e.response?.statusCode == 404
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
