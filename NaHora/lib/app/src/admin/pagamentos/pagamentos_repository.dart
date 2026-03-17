import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/pagamentos/models/adm_metodos_pagamento.dart';

class PagamentosRepository {
  final RestClient restClient;
  PagamentosRepository({required this.restClient});
  String path = "/adm";

  Future<List<AdmMetodosPagamento>> listarMetodosPagamento() async {
    try {
      Response response = await restClient.auth.dio.get(
        "$path/listarMetodosPagamento",
      );
      return response.data
          .map<AdmMetodosPagamento>((e) => AdmMetodosPagamento.fromMap(e))
          .toList();
    } catch (e, s) {
      log("ExceptionErrorListarMetodosPagamento: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> incluirMetodoPagamento(String nome) async {
    try {
      await restClient.auth.dio.post(
        "$path/incluirMetodosPagamentos",
        data: {"nome": nome},
      );
    } catch (e, s) {
      log("ExceptionErrorIncluirMetodoPagamento: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> editarMetodoPagamento(String nome, int id) async {
    try {
      await restClient.auth.dio.post(
        "$path/editarMetodosPagamentos",
        data: {"nome": nome, "id": id},
      );
    } catch (e, s) {
      log("ExceptionErrorEditarMP: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }

  Future<void> inativarMetodoPagamento(int id, bool ativo) async {
    try {
      await restClient.auth.dio.post(
        "$path/inativarMetodosPagamentos",
        data: {"id": id, "ativo": ativo},
      );
    } catch (e, s) {
      log("ExceptionErrorInaitvarMP: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
