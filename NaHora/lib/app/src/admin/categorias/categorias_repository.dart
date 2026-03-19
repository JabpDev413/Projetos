import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';

class CategoriasRepository {
  final RestClient restClient;
  CategoriasRepository({required this.restClient});
  String path = "/adm";

  Future<List<AdmCategoriasModel>> listarCategorias() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarCategorias",
      );
      return response.data
          .map<AdmCategoriasModel>((e) => AdmCategoriasModel.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarCategorias: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> incluirCategorias(String nome, String iconeSelecionado) async {
    try {
      await restClient.auth.dio.post(
        "$path/incluirCategoria",
        data: {"nome": nome, "icone": iconeSelecionado},
      );
    } catch (e, s) {
      log("ExceptionErrorIncluirCategorias: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> editarCategorias(
    String nome,
    int id,
    String iconeSelecionado,
  ) async {
    try {
      await restClient.auth.dio.post(
        "$path/editarCategoria",
        data: {"nome": nome, "id": id, "icone": iconeSelecionado},
      );
    } catch (e, s) {
      log("ExceptionErrorEditarCategorias: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
