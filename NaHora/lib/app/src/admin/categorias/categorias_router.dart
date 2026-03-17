import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/admin/categorias/categorias_controller.dart';
import 'package:nahora/app/src/admin/categorias/categorias_page.dart';
import 'package:nahora/app/src/admin/categorias/categorias_repository.dart';
import 'package:provider/provider.dart';

class CategoriasRouter {
  CategoriasRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<CategoriasRepository>(
        create: (context) => CategoriasRepository(restClient: context.read()),
      ),
      Provider<CategoriasController>(
        create: (context) =>
            CategoriasController(context.read<CategoriasRepository>()),
      ),
    ],
    child: const CategoriasPage(),
  );
}
