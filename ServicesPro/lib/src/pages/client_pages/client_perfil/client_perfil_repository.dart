import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';

class ClientPerfilRepository {
  final RestClient restClient;
  ClientPerfilRepository({required this.restClient});

  Future<void> salvarDadosEditados(
    String nome,
    String email,
    String telefone,
    String endereco,
    String foto,
  ) async {
    try {
      await restClient.auth.get(
        '/user/cliente/edit/info',
        queryParameters: {
          'nome': nome,
          'telefone': telefone,
          'email': email,
          'endereco': endereco,
          'foto': foto,
        },
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
