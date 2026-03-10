import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';

class PedidosRepository {
  final RestClient restClient;
  PedidosRepository({required this.restClient});
  String path = "/cliente";

  Future<List<PedidosModel>> listarPedidos() async {
    try {
      Response response = await restClient.auth.dio.get("$path/listarPedidos");
      return response.data
          .map<PedidosModel>((e) => PedidosModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarPedidos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> marcarFavorito(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/marcarFavorito",
        queryParameters: {'pedidoId': pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorMarcarFavorito: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
