import 'package:flutter/material.dart';
import 'package:nahora/app/core/providers/application_banding.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/theme/config_theme.dart';
import 'package:nahora/app/src/page/favorito/favorito_router.dart';
import 'package:nahora/app/src/page/home/home_router.dart';
import 'package:nahora/app/src/page/localizacao/localizacao_page.dart';
import 'package:nahora/app/src/page/login/login_router.dart';
import 'package:nahora/app/src/page/menu/menu_router.dart';
import 'package:nahora/app/src/page/pagamento/pagamento_router.dart';
import 'package:nahora/app/src/page/pedidos/pedidos_router.dart';
import 'package:nahora/app/src/page/perfil/perfil_router.dart';
import 'package:nahora/app/src/page/registrar/registrar_router.dart';
import 'package:nahora/app/src/page/sacola/sacola_router.dart';
import 'package:nahora/app/src/page/splash/splash_page.dart';

class NaHoraApp extends StatelessWidget {
  const NaHoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ApplicationBanding(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ConfigTheme.lighTheme,
        darkTheme: ConfigTheme.darkTheme,
        themeMode: ThemeMode.dark,
        initialRoute: Rotas.splash,
        routes: {
          Rotas.splash: (context) => const SplashPage(),
          Rotas.home: (context) => HomeRouter.page(),
          Rotas.menu: (context) => MenuRouter.page(),
          Rotas.login: (context) => LoginRouter.page(),
          Rotas.register: (context) => RegistrarRouter.page(),
          Rotas.localizacao: (context) => const LocalizacaoPage(),
          Rotas.sacola: (context) => SacolaRouter.page(),
          Rotas.pagamento: (context) => PagamentoRouter.page(),
          Rotas.pedidos: (context) => PedidosRouter.page(),
          Rotas.favoritos: (context) => FavoritoRouter.page(),
          Rotas.perfil: (context) => PerfilRouter.page(),
        },
      ),
    );
  }
}
