// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_request.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_responde.dart';

class ProdutosSellerRepository {
  final RestClient restClient;
  ProdutosSellerRepository({required this.restClient});

  Future<List<ProdutoSellerResponde>> addProduct(
    ProdutoSellerRequest body,
  ) async {
    try {
      final response = await restClient.auth.dio.post(
        '/seller/addProduct',
        data: body.toJson(),
      );
      return response.data
          .map<ProdutoSellerResponde>((c) => ProdutoSellerResponde.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<List<ProdutoSellerResponde>> findAllProduct() async {
    try {
      final response = await restClient.auth.dio.get('/seller/findAllProduct');
      return response.data
          .map<ProdutoSellerResponde>((c) => ProdutoSellerResponde.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<List<ProdutoSellerResponde>> salvarlteracoes(
    ProdutoSellerRequest body,
  ) async {
    try {
      final response = await restClient.auth.dio.post(
        '/seller/editProduct',
        data: body.toJson(),
      );
      return response.data
          .map<ProdutoSellerResponde>((c) => ProdutoSellerResponde.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<List<ProdutoSellerResponde>> excluirProduto(int id) async {
    try {
      final response = await restClient.auth.dio.delete(
        '/seller/deleteProduct',
        queryParameters: {'id': id},
      );
      return response.data
          .map<ProdutoSellerResponde>((c) => ProdutoSellerResponde.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
