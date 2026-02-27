import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/models/pagamento_model.dart';

class PagamentoRepository {
  final RestClient restClient;
  PagamentoRepository({required this.restClient});
  String path = "/pagamento";

  Future<List<PagamentoModel>> listarMetodosPagamento() async {
    try {
      Response response = await restClient.auth.get(
        "$path/listarMetodosPagamento",
      );
      log(response.data);
      return response.data
          .map<PagamentoModel>((e) => PagamentoModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarMetodosPagamentos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
