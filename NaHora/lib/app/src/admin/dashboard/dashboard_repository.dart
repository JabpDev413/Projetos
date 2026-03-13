import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';

class DashboardRepository {
  final RestClient restClient;
  DashboardRepository({required this.restClient});
  String path = "/adm";

  Future<List<AdmPedidosModel>> listarPedidos() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/buscarPedidosAdm",
      );
      return response.data
          .map<AdmPedidosModel>((e) => AdmPedidosModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarPedidos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> aceitarPedido(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/aceitarPedido",
        queryParameters: {"pedidoId": pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorAceitarPedido: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> pedidoPronto(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/pedidoPronto",
        queryParameters: {"pedidoId": pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorPedidoPronto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> pedidoEntrega(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/pedidoEntrega",
        queryParameters: {"pedidoId": pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorPedidoPronto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> pedidoCancelar(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/pedidoCancelar",
        queryParameters: {"pedidoId": pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorPedidoCancelar: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> pedidoFinalizar(int pedidoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/pedidoFinalizar",
        queryParameters: {"pedidoId": pedidoId},
      );
    } catch (e, s) {
      log("ExceptionErrorPedidoCancelar: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
