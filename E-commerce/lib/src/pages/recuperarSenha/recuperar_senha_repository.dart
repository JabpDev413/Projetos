// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/usuario_password_reset_response.dart';

class RecuperarSenhaRepository {
  final RestClient restClient;
  RecuperarSenhaRepository({required this.restClient});

  Future<UsuarioPasswordResetResponse> resetPasswordCode(String email) async {
    try {
      final response = await restClient.unauth.dio.get(
        '/auth/reset-code',
        queryParameters: {'email': email},
      );
      return UsuarioPasswordResetResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<void> verificarCode(String email, int code) async {
    try {
      await restClient.unauth.dio.get(
        '/auth/verifi-code',
        queryParameters: {'email': email, 'code': code},
      );
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<void> resetPassword(String email, String password) async {
    try {
      await restClient.unauth.dio.get(
        '/auth/reset-password',
        queryParameters: {'email': email, 'password': password},
      );
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
