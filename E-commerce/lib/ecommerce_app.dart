import 'package:ecommerce/core/providers/application_banding.dart';
import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/theme/config_theme.dart';
import 'package:ecommerce/src/pages/login/login_page.dart';
import 'package:ecommerce/src/pages/recuperarSenha/informar_senha_nova.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_page.dart';
import 'package:ecommerce/src/pages/register/register_router.dart';
import 'package:ecommerce/src/pages/splash/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return OverlaySupport.global(
      child: ApplicationBanding(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ConfigTheme.lightTheme,
          darkTheme: ConfigTheme.darkTheme,
          themeMode: ThemeMode.system,
          initialRoute: Rotas.splash,
          routes: {
            Rotas.splash: (context) => const SplashPage(),
            Rotas.register: (context) => RegisterRouter.page(),
            Rotas.login: (context) => LoginPage(),
            Rotas.recuperarSenha: (context) => RecuperarSenhaPage(),
            Rotas.recuperarSenhaTemporario: (context) => InformarSenhaNova(),
          },
        ),
      ),
    );
  }
}
