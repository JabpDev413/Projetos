import 'package:flutter/material.dart';
import 'package:innamoratoapp/src/pages/register/registrar_controller.dart';
import 'package:innamoratoapp/src/pages/register/registrar_page.dart';
import 'package:innamoratoapp/src/pages/register/registrar_repository.dart';
import 'package:provider/provider.dart';

class RegistrarRouter {
  RegistrarRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<RegistrarRepository>(
        create: (context) => RegistrarRepository(restClient: context.read()),
      ),
      Provider<RegistrarController>(
        create: (context) =>
            RegistrarController(context.read<RegistrarRepository>()),
      ),
    ],
    child: const RegistrarPage(),
  );
}
