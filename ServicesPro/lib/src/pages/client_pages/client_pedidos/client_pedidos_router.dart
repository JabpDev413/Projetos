import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_controller.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_repository.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_screen.dart';

class ClientPedidosRouter {
  ClientPedidosRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ClientPedidosRepository>(
        create: (context) =>
            ClientPedidosRepository(restClient: context.read()),
      ),
      Provider<ClientPedidosController>(
        create: (context) =>
            ClientPedidosController(context.read<ClientPedidosRepository>()),
      ),
    ],
    child: const ClientPedidosScreen(),
  );
}
