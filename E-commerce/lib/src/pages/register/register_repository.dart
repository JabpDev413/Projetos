// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';

class RegisterRepository {
  final RestClient restClient;
  RegisterRepository({required this.restClient});

  Future<UserTokenDtoResponse> register(UsuarioRegistroDtoRequest body) async {
    try {
      final response = await restClient.unauth.dio.post(
        '/auth/register',
        data: body.toJson(),
      );
      return UserTokenDtoResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
