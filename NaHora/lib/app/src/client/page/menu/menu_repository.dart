import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/home/models/home_response.dart';

class MenuRepository {
  final RestClient restClient;
  MenuRepository({required this.restClient});
  String path = "/menu";

  // Future<List<MenuResponse>> listarProdutoAtivosEPromocoes() async {
  //   try {
  //     Response response = await restClient.unauth.get(
  //       "$path/listarProdutosAtivosEPromocao",
  //     );
  //     return response.data
  //         .map<MenuResponse>((e) => MenuResponse.fromMap(e))
  //         .toList();
  //   } catch (e, s) {
  //     log("ExceptionErrorBuscaProdutosEspecificos: StrackTrace: $s");
  //     throw CreateException.dioException(e);
  //   }
  // }
}
