// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:ecommerce/src/models/categorias_model.dart';

class HomeSellerRepository {
  final RestClient restClient;
  HomeSellerRepository({required this.restClient});

  Future<List<CategoriasModel>> findAllCategorys() async {
    try {
      final response = await restClient.auth.dio.get('/app/findAllCategorys');
      return response.data
          .map<CategoriasModel>((c) => CategoriasModel.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<UserTokenDtoResponse> ativeStore(bool ativeStore) async {
    try {
      final response = await restClient.auth.dio.put(
        '/seller/ativeStore',
        data: ativeStore,
      );
      return UserTokenDtoResponse.fromMap(response.data);
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
