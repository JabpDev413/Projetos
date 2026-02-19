import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_controller.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_repository.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_screen.dart';

class ClientHistoricoServicoRouter {
  ClientHistoricoServicoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ClientHistoricoServicoRepository>(
        create: (context) =>
            ClientHistoricoServicoRepository(restClient: context.read()),
      ),
      Provider<ClientHistoricoServicoController>(
        create: (context) => ClientHistoricoServicoController(
          context.read<ClientHistoricoServicoRepository>(),
        ),
      ),
    ],
    child: const ClientHistoricoServicoScreen(),
  );
}
