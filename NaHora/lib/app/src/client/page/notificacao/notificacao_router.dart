import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_controller.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_page.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_repository.dart';
import 'package:provider/provider.dart';

class NotificacaoRouter {
  NotificacaoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<NotificacaoRepository>(
        create: (context) => NotificacaoRepository(restClient: context.read()),
      ),
      Provider<NotificacaoController>(
        create: (context) =>
            NotificacaoController(context.read<NotificacaoRepository>()),
      ),
    ],
    child: const NotificacaoPage(),
  );
}
