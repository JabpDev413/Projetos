import 'package:flutter/material.dart';
import 'package:nahora/app/core/providers/application_banding.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/theme/config_theme.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_router.dart';
import 'package:nahora/app/src/admin/home/home_adm_page.dart';
import 'package:nahora/app/src/admin/login/login_adm_router.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_router.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_router.dart';
import 'package:nahora/app/src/client/page/home/home_router.dart';
import 'package:nahora/app/src/client/page/localizacao/localizacao_page.dart';
import 'package:nahora/app/src/client/page/login/login_router.dart';
import 'package:nahora/app/src/client/page/menu/menu_router.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_router.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_router.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_router.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_router.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_router.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_router.dart';
import 'package:nahora/app/src/client/page/splash/splash_page.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_router.dart';
import 'package:overlay_support/overlay_support.dart';

class NaHoraApp extends StatelessWidget {
  const NaHoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return OverlaySupport.global(
      child: ApplicationBanding(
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
            Rotas.notificacao: (context) => NotificacaoRouter.page(),
            //!-------------------------------------------------------------------
            Rotas.homeAdm: (context) => HomeAdmPage(),
            Rotas.loginAdm: (context) => LoginAdmRouter.page(),
            Rotas.dashboardPedidos: (context) => DashboardRouter.page(),
            Rotas.perfilAdm: (context) => AdmPerfilRouter.page(),
            //!-------------------------------------------------------------------
            Rotas.entregadorHome: (context) => EntregadorRouter.page(),
          },
        ),
      ),
    );
  }
}
