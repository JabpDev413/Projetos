import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_controller.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_repository.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_screen.dart';

class ClientCriarPedidoRouter {
  ClientCriarPedidoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ClientCriarPedidoRepository>(
        create: (context) =>
            ClientCriarPedidoRepository(restClient: context.read()),
      ),
      Provider<ClientCriarPedidoController>(
        create: (context) => ClientCriarPedidoController(
          context.read<ClientCriarPedidoRepository>(),
        ),
      ),
    ],
    child: const ClientCriarPedidoScreen(),
  );
}
