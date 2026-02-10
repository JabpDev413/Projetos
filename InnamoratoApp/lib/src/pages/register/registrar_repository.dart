import 'package:dio/dio.dart';
import 'package:innamoratoapp/core/exceptions/create_exception.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/core/rest_client/rest_client.dart';
import 'package:innamoratoapp/src/pages/register/models/response_token.dart';

class RegistrarRepository {
  final RestClient restClient;
  RegistrarRepository({required this.restClient});

  Future<ResponseToken> salvarMesa(String mesa) async {
    try {
      final response = await restClient.unauth.get(
        '/cliente/salvar/mesa',
        queryParameters: {'mesa': mesa},
      );
      return ResponseToken.fromMap(response.data);
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
