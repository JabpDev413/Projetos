import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_controller.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_page.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_repository.dart';
import 'package:provider/provider.dart';

class PedidosRouter {
  PedidosRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PedidosRepository>(
        create: (context) => PedidosRepository(restClient: context.read()),
      ),
      Provider<PedidosController>(
        create: (context) =>
            PedidosController(context.read<PedidosRepository>()),
      ),
    ],
    child: const PedidosPage(),
  );
}
