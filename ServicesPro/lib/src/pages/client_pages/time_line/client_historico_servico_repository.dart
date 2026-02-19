import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/models/client/historico_servico/client_timeline_item.dart';

class ClientHistoricoServicoRepository {
  final RestClient restClient;
  ClientHistoricoServicoRepository({required this.restClient});

  Future<ClientTimelineItem> buscarTimeLine(int idPedido) async {
    try {
      final response = await restClient.auth.get(
        '/user/buscar/timeline',
        queryParameters: {'idPedido': idPedido},
      );
      return ClientTimelineItem.fromMap(response.data);
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<void> cancelarServico(int idPedido) async {
    try {
      await restClient.auth.get(
        '/user/cliente/cancelar/services',
        queryParameters: {'idPedido': idPedido},
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
