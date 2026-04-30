import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_page.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PedidosSellerRouter {
  PedidosSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PedidosSellerRepository>(
        create: (context) =>
            PedidosSellerRepository(restClient: context.read()),
      ),
      Provider<PedidosSellerController>(
        create: (context) =>
            PedidosSellerController(context.read<PedidosSellerRepository>()),
      ),
    ],
    child: const PedidosSellerPage(),
  );
}
