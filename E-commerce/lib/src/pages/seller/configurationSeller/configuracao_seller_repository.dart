// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';

class ConfiguracaoSellerRepository {
  final RestClient restClient;
  ConfiguracaoSellerRepository({required this.restClient});

  Future<UserTokenDtoResponse> editUsuario(
    UsuarioRegistroDtoRequest body,
  ) async {
    try {
      final response = await restClient.auth.dio.put(
        '/app/editUser',
        data: body.toJson(),
      );
      return UserTokenDtoResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
