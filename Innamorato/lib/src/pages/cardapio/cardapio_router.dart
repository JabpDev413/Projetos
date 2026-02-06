import 'package:flutter/material.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_controller.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_page.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_repository.dart';
import 'package:provider/provider.dart';

class CardapioRouter {
  CardapioRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<CardapioRepository>(
        create: (context) => CardapioRepository(restClient: context.read()),
      ),
      Provider<CardapioController>(
        create: (context) =>
            CardapioController(context.read<CardapioRepository>()),
      ),
    ],
    child: const CardapioPage(),
  );
}
