import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/page/home/models/home_response.dart';

class PerfilRepository {
  final RestClient restClient;
  PerfilRepository({required this.restClient});

  String path = "/cliente";

  // Future<HomeResponse> listarProdutoAtivosEPromocoes() async {
  //   try {
  //     Response response = await restClient.unauth.get(
  //       "$path/listarProdutosAtivosEPromocao",
  //     );
  //     return HomeResponse.fromMap(response.data);
  //   } catch (e, s) {
  //     log("listarProdutoAtivosEPromocoes: StrackTrace: $s");
  //     throw CreateException.dioException(e);
  //   }
  // }
}
