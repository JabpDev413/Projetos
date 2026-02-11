import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:innamorato/core/providers/application_banding.dart';
import 'package:innamorato/core/router/rotas.dart';
import 'package:innamorato/core/ui/theme/config_theme.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_router.dart';
import 'package:innamorato/src/pages/home/home_router.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_router.dart';
import 'package:innamorato/src/pages/produto/produto_router.dart';
import 'package:innamorato/src/pages/splash/splash_page.dart';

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
          Rotas.home: (context) => HomeRouter.page(),
          Rotas.cardapio: (context) => CardapioRouter.page(),
          Rotas.modalidade: (context) => ModalidadeRouter.page(),
          Rotas.produto: (context) => ProdutoRouter.page(),
        },
      ),
    );
  }
}
