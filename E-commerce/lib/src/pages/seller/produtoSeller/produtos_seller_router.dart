import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_page.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProdutosSellerRouter {
  ProdutosSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ProdutosSellerRepository>(
        create: (context) =>
            ProdutosSellerRepository(restClient: context.read()),
      ),
      Provider<ProdutosSellerController>(
        create: (context) =>
            ProdutosSellerController(context.read<ProdutosSellerRepository>()),
      ),
    ],
    child: const ProdutosSellerPage(),
  );
}
