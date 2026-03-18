import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/models/notificacao_model.dart';

class NotificacaoRepository {
  final RestClient restClient;
  NotificacaoRepository({required this.restClient});
  String path = "/cliente";

  Future<List<NotificacaoModel>> buscarNotificacoes() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/buscarNotificacoes",
      );
      return response.data
          .map<NotificacaoModel>((e) => NotificacaoModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorBuscaNotificacoes: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<List<NotificacaoModel>> visualizarNotificacoes() async {
    try {
      final response = await restClient.auth.dio.post(
        "$path/visualizarNotificacoes",
      );
      return response.data
          .map<NotificacaoModel>((e) => NotificacaoModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorVisualizarNotificacoes: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
