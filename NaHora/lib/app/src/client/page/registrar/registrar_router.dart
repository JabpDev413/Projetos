import 'package:flutter/widgets.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_controller.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_page.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_repository.dart';
import 'package:provider/provider.dart';

class RegistrarRouter {
  RegistrarRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<RegistrarController>(
        create: (context) =>
            RegistrarController(context.read<RegistrarRepository>()),
      ),
      Provider<RegistrarRepository>(
        create: (context) =>
            RegistrarRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const RegistrarPage(),
  );
}
