import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/home/models/home_response.dart';

class SacolaRepository {
  final RestClient restClient;
  SacolaRepository({required this.restClient});

  String path = "/sacola";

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
