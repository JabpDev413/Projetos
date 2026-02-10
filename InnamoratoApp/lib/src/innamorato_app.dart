import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:innamoratoapp/core/providers/application_banding.dart';
import 'package:innamoratoapp/core/router/rotas.dart';
import 'package:innamoratoapp/core/ui/theme/config_theme.dart';
import 'package:innamoratoapp/src/pages/home/home_router.dart';
import 'package:innamoratoapp/src/pages/payment/payment_router.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_router.dart';
import 'package:innamoratoapp/src/pages/principal/principal_page.dart';
import 'package:innamoratoapp/src/pages/register/registrar_router.dart';
import 'package:innamoratoapp/src/pages/splash/splash_page.dart';

class InnamoratoApp extends StatefulWidget {
  const InnamoratoApp({super.key});

  @override
  State<InnamoratoApp> createState() => _InnamoratoAppState();
}

class _InnamoratoAppState extends State<InnamoratoApp> {
  @override
  Widget build(BuildContext context) {
    return ApplicationBanding(
      child: MaterialApp(
        theme: ConfigTheme.lighTheme,
        darkTheme: ConfigTheme.darkTheme,
        themeMode: ThemeMode.light,
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR')],
        routes: {
          Rotas.splash: (context) => SplashPage(),
          Rotas.principal: (context) => PrincipalPage(),
          Rotas.home: (context) => HomeRouter.page(),
          Rotas.payment: (context) => PaymentRouter.page(),
          Rotas.registrar: (context) => RegistrarRouter.page(),
          Rotas.pedidos: (context) => PedidosRouter.page(),
        },
      ),
    );
  }
}
