import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';

class EntregadorRepository {
  final RestClient restClient;
  EntregadorRepository({required this.restClient});
  String path = "/entregador";

  Future<List<EntregadorPedidoResponse>> listarPedidos(
    List<int> idsPedidos,
  ) async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarPedidos",
        queryParameters: {"idsPedidos": idsPedidos},
      );
      return response.data
          .map<EntregadorPedidoResponse>(
            (e) => EntregadorPedidoResponse.fromMap(e),
          )
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarPedidos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> aceitarEntrega(int pedidoId) async {
    try {
      await restClient.auth.dio.post(
        "$path/aceitarEntrega",
        data: {'pedidoId': pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorAceitarEntrega: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
