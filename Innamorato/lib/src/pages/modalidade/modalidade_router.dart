import 'package:flutter/material.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_controller.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_page.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_repository.dart';
import 'package:provider/provider.dart';

class ModalidadeRouter {
  ModalidadeRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ModalidadeRepository>(
        create: (context) => ModalidadeRepository(restClient: context.read()),
      ),
      Provider<ModalidadeController>(
        create: (context) =>
            ModalidadeController(context.read<ModalidadeRepository>()),
      ),
    ],
    child: const ModalidadePage(),
  );
}
