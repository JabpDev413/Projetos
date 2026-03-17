import 'dart:developer';

import 'package:nahora/app/core/exceptions/create_exception.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';

class AdmPerfilRepository {
  final RestClient restClient;
  AdmPerfilRepository({required this.restClient});
  String path = "/adm";

  Future<UsuarioModel> editarInformacoesADM(String nome, String senha) async {
    try {
      final response = await restClient.auth.dio.post(
        "$path/editarInformacoesADM",
        data: {"nome": nome, "senha": senha},
      );
      return UsuarioModel.fromMap(response.data);
    } catch (e, s) {
      log("ExceptionErrorEditarInformacoes: StrackTrace: $s");
      throw CreateException.dioException(e);
    }
  }
}
