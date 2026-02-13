import 'package:dio/dio.dart';
import 'package:servicespro/core/exceptions/create_exception.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';
import 'package:servicespro/src/models/categorias_model.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/models/cliente_pedido_servico.dart';

class ClientCriarPedidoRepository {
  final RestClient restClient;
  ClientCriarPedidoRepository({required this.restClient});

  Future<List<CategoriasModel>> buscarCategorias() async {
    try {
      final response = await restClient.auth.get('/categorias/buscar');
      return List<CategoriasModel>.from(
        response.data.map((item) => CategoriasModel.fromMap(item)),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<void> salvarPedidoServico(ClientePedidoServico body) async {
    try {
      await restClient.auth.post(
        '/user/cliente/public/service',
        data: body.toJson(),
      );
    } on DioException catch (e) {
      e.response?.statusCode == 401 || e.response?.statusCode == 403
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
