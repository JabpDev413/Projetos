import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/models/adm_produtos_categorias.dart';

class ProdutoRepository {
  final RestClient restClient;
  ProdutoRepository({required this.restClient});
  String path = "/adm";

  Future<AdmProdutosCategorias> listarProdutosCategorias() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarProdutosCategorias",
      );
      return AdmProdutosCategorias.fromMap(response.data);
    } catch (e, s) {
      log("ExceptionErrorListarProdutos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
