import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';

class PerfilRepository {
  final RestClient restClient;
  PerfilRepository({required this.restClient});

  String path = "/cliente";

  Future<Map<String, dynamic>> editarInformacoesUsuario(
    String nome,
    String endereco,
    String telefone,
  ) async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/editarInformacoes",
        queryParameters: {
          "nome": nome,
          "endereco": endereco,
          "telefone": telefone,
        },
      );
      return response.data;
    } catch (e, s) {
      log("EditarInformacoesUsuario: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
