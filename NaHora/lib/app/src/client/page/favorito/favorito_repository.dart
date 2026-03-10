import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';

class FavoritoRepository {
  final RestClient restClient;
  FavoritoRepository({required this.restClient});
  String path = "/cliente";

  Future<List<PedidosModel>> listarFavoritos() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarFavoritos",
      );
      return response.data
          .map<PedidosModel>((e) => PedidosModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarFavoritos: StrackTrace: $s");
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

  Future<void> refazerPedido(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/refazerPedido",
        queryParameters: {'pedidoId': pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorRefazerPedido: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
