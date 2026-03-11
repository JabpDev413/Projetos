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
}
