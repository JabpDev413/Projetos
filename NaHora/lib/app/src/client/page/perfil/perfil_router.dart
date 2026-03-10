import 'package:flutter/widgets.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_controller.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_page.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_repository.dart';
import 'package:provider/provider.dart';

class PerfilRouter {
  PerfilRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PerfilController>(
        create: (context) => PerfilController(context.read<PerfilRepository>()),
      ),
      Provider<PerfilRepository>(
        create: (context) =>
            PerfilRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const PerfilPage(),
  );
}
