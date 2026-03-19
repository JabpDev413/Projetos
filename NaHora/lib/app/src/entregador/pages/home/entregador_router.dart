import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_controller.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_home_page.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_repository.dart';
import 'package:provider/provider.dart';

class EntregadorRouter {
  EntregadorRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<EntregadorRepository>(
        create: (context) => EntregadorRepository(restClient: context.read()),
      ),
      Provider<EntregadorController>(
        create: (context) =>
            EntregadorController(context.read<EntregadorRepository>()),
      ),
    ],
    child: const EntregadorHomePage(),
  );
}
