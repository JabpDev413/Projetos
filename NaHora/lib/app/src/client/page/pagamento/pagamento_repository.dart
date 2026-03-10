import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/models/pagamento_model.dart';
import 'package:nahora/app/src/client/page/pagamento/models/cliente_pedido_request.dart';
import 'package:nahora/app/src/client/page/pagamento/models/gerar_pix_request.dart';
import 'package:nahora/app/src/client/page/pagamento/models/gerar_pix_response.dart';

class PagamentoRepository {
  final RestClient restClient;
  PagamentoRepository({required this.restClient});
  String path = "/pagamento";

  Future<List<PagamentoModel>> listarMetodosPagamento() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarMetodosPagamento",
      );
      return response.data
          .map<PagamentoModel>((e) => PagamentoModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarMetodosPagamentos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<GerarPixResponse> gerarPix(GerarPixRequest request) async {
    try {
      final response = await restClient.auth.dio.post(
        "$path/gerarPix",
        data: request.toJson(),
      );
      return GerarPixResponse.fromMap(response.data);
    } catch (e, s) {
      log("ExceptionErrorGerarPix: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<bool> statusPix(int paymentId) async {
    try {
      final response = await restClient.auth.dio.get(
        "$path/statusPix",
        queryParameters: {'paymentId': paymentId},
      );
      return response.data['aprovado'];
    } catch (e, s) {
      log("ExceptionErrorStatusPix: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> realizarPedido(ClientePedidoRequest request) async {
    try {
      await restClient.auth.dio.post(
        "/cliente/criarPedido",
        data: request.toJson(),
      );
    } catch (e, s) {
      log("ExceptionErrorCriarPedido: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
