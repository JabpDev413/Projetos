import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_controller.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_page.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_repository.dart';
import 'package:provider/provider.dart';

class PagamentosRouter {
  PagamentosRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PagamentosRepository>(
        create: (context) => PagamentosRepository(restClient: context.read()),
      ),
      Provider<PagamentosController>(
        create: (context) =>
            PagamentosController(context.read<PagamentosRepository>()),
      ),
    ],
    child: const PagamentosPage(),
  );
}
