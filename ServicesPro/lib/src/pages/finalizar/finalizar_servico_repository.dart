import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/pages/finalizar/models/finalizar_servico_model.dart';

class FinalizarServicoRepository {
  final RestClient restClient;
  FinalizarServicoRepository({required this.restClient});

  Future<void> finalizar(FinalizarServicoModel body) async {
    try {
      await restClient.auth.post('/user/finalizar', data: body.toJson());
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
