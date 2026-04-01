// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/request/usuario_login_dto_request.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';

class LoginRepository {
  final RestClient restClient;
  LoginRepository({required this.restClient});

  Future<UserTokenDtoResponse> login(UsuarioLoginDtoRequest body) async {
    try {
      final response = await restClient.unauth.dio.post(
        '/auth/login',
        data: body.toJson(),
      );
      return UserTokenDtoResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
