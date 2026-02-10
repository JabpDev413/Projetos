import 'package:flutter/material.dart';
import 'package:innamorato/src/pages/produto/produto_controller.dart';
import 'package:innamorato/src/pages/produto/produto_page.dart';
import 'package:innamorato/src/pages/produto/produto_repository.dart';
import 'package:provider/provider.dart';

class ProdutoRouter {
  ProdutoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ProdutoRepository>(
        create: (context) => ProdutoRepository(restClient: context.read()),
      ),
      Provider<ProdutoController>(
        create: (context) =>
            ProdutoController(context.read<ProdutoRepository>()),
      ),
    ],
    child: const ProdutoPage(),
  );
}
