import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_controller.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_repository.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_screen.dart';

class ClientPerfilRouter {
  ClientPerfilRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ClientPerfilRepository>(
        create: (context) => ClientPerfilRepository(restClient: context.read()),
      ),
      Provider<ClientPerfilController>(
        create: (context) =>
            ClientPerfilController(context.read<ClientPerfilRepository>()),
      ),
    ],
    child: const ClientPerfilScreen(),
  );
}
