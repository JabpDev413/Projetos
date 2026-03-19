import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';

class EntregadorRepository {
  final RestClient restClient;
  EntregadorRepository({required this.restClient});
  String path = "/entregador";

  Future<List<EntregadorPedidoResponse>> listarPedidos() async {
    try {
      Response response = await restClient.auth.dio.get("$path/listarPedidos");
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
}
