import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';

class LoginRepository {
  final RestClient restClient;
  LoginRepository({required this.restClient});

  String path = "/auth";

  Future<UsuarioModel> login(String email, String password) async {
    try {
      Response response = await restClient.unauth.dio.get(
        "$path/login",
        queryParameters: {"email": email, "password": password},
      );
      return UsuarioModel.fromMap(response.data);
    } catch (e, s) {
      log("login: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
