import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_controller.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_page.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_repository.dart';
import 'package:provider/provider.dart';

class PagamentoRouter {
  PagamentoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PagamentoRepository>(
        create: (context) => PagamentoRepository(restClient: context.read()),
      ),
      Provider<PagamentoController>(
        create: (context) =>
            PagamentoController(context.read<PagamentoRepository>()),
      ),
    ],
    child: const PagamentoPage(),
  );
}
