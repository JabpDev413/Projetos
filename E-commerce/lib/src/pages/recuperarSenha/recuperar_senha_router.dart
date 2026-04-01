import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_controller.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_page.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RecuperarSenhaRouter {
  RecuperarSenhaRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<RecuperarSenhaController>(
        create: (context) =>
            RecuperarSenhaController(context.read<RecuperarSenhaRepository>()),
      ),
      Provider<RecuperarSenhaRepository>(
        create: (context) =>
            RecuperarSenhaRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const RecuperarSenhaPage(),
  );
}
