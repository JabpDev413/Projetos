import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_finalizar.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';
import 'package:nahora/app/src/entregador/pages/home/models/relatorios_totais_pedidos_entregador.dart';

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

  Future<void> aceitarEntrega(List<int> idsPedidos) async {
    try {
      await restClient.auth.dio.post("$path/aceitarEntrega", data: idsPedidos);
    } catch (e, s) {
      log("ExceptionErrorAceitarEntrega: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> recusarEntrega(List<int> idsPedidos) async {
    try {
      await restClient.auth.dio.post("$path/recusarEntrega", data: idsPedidos);
    } catch (e, s) {
      log("ExceptionErrorRecusarEntrega: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<List<EntregadorPedidoResponse>> pedidosAceitos() async {
    try {
      Response response = await restClient.auth.dio.get("$path/pedidosAceitos");
      return response.data
          .map<EntregadorPedidoResponse>(
            (e) => EntregadorPedidoResponse.fromMap(e),
          )
          .toList();
    } catch (e, s) {
      log("ExceptionErrorPedidosAcietos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<List<EntregadorPedidoResponse>> pedidosEmRota() async {
    try {
      Response response = await restClient.auth.dio.get("$path/pedidosEmRota");
      return response.data
          .map<EntregadorPedidoResponse>(
            (e) => EntregadorPedidoResponse.fromMap(e),
          )
          .toList();
    } catch (e, s) {
      log("ExceptionErrorPedidosEmRota: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<RelatoriosTotaisPedidosEntregador> pedidosTotais() async {
    try {
      Response response = await restClient.auth.dio.get("$path/pedidosTotais");
      return RelatoriosTotaisPedidosEntregador.fromMap(response.data);
    } catch (e, s) {
      log("ExceptionErrorPedidosTotais: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> liberarPedidos(List<int> idsPedidos) async {
    try {
      await restClient.auth.dio.post("$path/liberarPedido", data: idsPedidos);
    } catch (e, s) {
      log("ExceptionErrorLiberarPedidos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> entregarPedido(EntregadorPedidoFinalizar pedido) async {
    try {
      await restClient.auth.dio.post(
        "$path/entregarPedido",
        data: pedido.toJson(),
      );
    } catch (e, s) {
      log("ExceptionErrorEntregarPedidos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
