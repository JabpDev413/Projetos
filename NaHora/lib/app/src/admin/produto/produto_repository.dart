import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/models/adm_produtos_categorias.dart';
import 'package:nahora/app/src/admin/produto/models/adm_produto_request.dart';
import 'package:nahora/app/src/admin/produto/models/adm_promocao_request.dart';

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

  Future<void> incluirProduto(AdmProdutoRequest request) async {
    try {
      await restClient.auth.dio.post(
        "$path/incluirProduto",
        data: request.toJson(),
      );
    } catch (e, s) {
      log("ExceptionErrorINncluirProdutos: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> inativarPromocao(AdmPromocaoRequest request) async {
    try {
      await restClient.auth.dio.post(
        "$path/incluirPromocao",
        data: request.toJson(),
      );
    } catch (e, s) {
      log("ExceptionErrorInativarProduto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> editarProduto(AdmProdutoRequest request) async {
    try {
      await restClient.auth.dio.post(
        "$path/editarProduto",
        data: request.toJson(),
      );
    } catch (e, s) {
      log("ExceptionErrorEditarProduto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> inativarProduto(int produtoId) async {
    try {
      await restClient.auth.dio.get(
        "$path/inativarProduto",
        queryParameters: {"produtoId": produtoId},
      );
    } catch (e, s) {
      log("ExceptionErrorInativarProduto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> deletarProduto(int produtoId) async {
    try {
      await restClient.auth.dio.delete(
        "$path/deletarProduto",
        queryParameters: {"produtoId": produtoId},
      );
    } catch (e, s) {
      log("ExceptionErrorDeletarProduto: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
