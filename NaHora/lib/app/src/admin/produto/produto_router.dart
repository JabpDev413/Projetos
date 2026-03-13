import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/admin/produto/produto_controller.dart';
import 'package:nahora/app/src/admin/produto/produto_page.dart';
import 'package:nahora/app/src/admin/produto/produto_repository.dart';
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
