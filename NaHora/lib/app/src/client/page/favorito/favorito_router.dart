import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_controller.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_page.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_repository.dart';
import 'package:provider/provider.dart';

class FavoritoRouter {
  FavoritoRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<FavoritoRepository>(
        create: (context) => FavoritoRepository(restClient: context.read()),
      ),
      Provider<FavoritoController>(
        create: (context) =>
            FavoritoController(context.read<FavoritoRepository>()),
      ),
    ],
    child: const FavoritoPage(),
  );
}
