import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';

class RegistrarRepository {
  final RestClient restClient;
  RegistrarRepository({required this.restClient});

  String path = "/auth";

  Future<Map<String, dynamic>> registrar(UsuarioModel usuarioModel) async {
    try {
      Response response = await restClient.unauth.dio.post(
        "$path/register",
        data: usuarioModel.toJson(),
      );
      return response.data;
    } catch (e, s) {
      log("registrar: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
