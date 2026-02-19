import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_controller.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_repository.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_screen.dart';

class FinalizarServicoRouter {
  FinalizarServicoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<FinalizarServicoRepository>(
        create: (context) =>
            FinalizarServicoRepository(restClient: context.read()),
      ),
      Provider<FinalizarServicoController>(
        create: (context) => FinalizarServicoController(
          context.read<FinalizarServicoRepository>(),
        ),
      ),
    ],
    child: const FinalizarServicoScreen(),
  );
}
