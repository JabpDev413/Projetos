import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:servicespro/core/providers/application_banding.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/theme/config_theme.dart';
import 'package:servicespro/src/pages/client_pages/client_categorias_screen.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_router.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_router.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_router.dart';
import 'package:servicespro/src/pages/employee_pages/employee_detalhes_pedido_screen.dart';
import 'package:servicespro/src/pages/employee_pages/employee_principal_screen.dart';
import 'package:servicespro/src/pages/finalizar_servico_screen.dart';
import 'package:servicespro/src/pages/client_pages/client_historico_servico_screen.dart';
import 'package:servicespro/src/pages/receber_codigo_redefinir_senha_screen.dart';
import 'package:servicespro/src/pages/redefinir_senha_screen.dart';
import 'package:servicespro/src/pages/register_client_employee_screen.dart';
import 'package:servicespro/src/pages/splash_screen.dart';
import 'package:servicespro/src/pages/suporte_screen.dart';
import 'package:servicespro/src/pages/termos_politica_screen.dart';
import 'package:servicespro/src/routers/chat_especifico_router.dart';
import 'package:servicespro/src/routers/chat_router.dart';
import 'package:servicespro/src/routers/client/client_home_router.dart';
import 'package:servicespro/src/routers/login_router.dart';
import 'package:servicespro/src/routers/register_router.dart';
import 'package:servicespro/src/services/global_context_key.dart';
import 'package:servicespro/src/services/local_notificacao_service.dart';

class ServicesProApp extends StatelessWidget {
  final _navKey = GlobalKey<NavigatorState>();
  ServicesProApp({super.key}) {
    LocalNotificacaoService.navigatorKey = _navKey;
    GlobalContextKey.instance.navigatorKey = _navKey;
  }

  @override
  Widget build(BuildContext context) {
    return ApplicationBanding(
      child: MaterialApp(
        theme: ConfigTheme.lighTheme,
        navigatorKey: _navKey,
        darkTheme: ConfigTheme.darkTheme,
        themeMode: ThemeMode.system,
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pt', 'BR')],
        routes: {
          Rotas.splash: (context) => SplashScreen(),
          Rotas.clientPerfil: (context) => ClientPerfilRouter.page(),
          Rotas.clientHistoricoServico: (context) =>
              ClientHistoricoServicoScreen(),
          Rotas.clientFinalizarServico: (context) => FinalizarServicoScreen(),
          Rotas.suporte: (context) => SuporteScreen(),
          Rotas.clientCategoriasServicos: (context) => ClientCategoriasScreen(),
          Rotas.clientHome: (context) => ClientHomeRouter.page(),
          Rotas.employeeHome: (context) => EmployeePrincipalScreen(),
          // Rotas.employeeDetalhesServico: (context) =>
          //     EmployeeDetalhesPedidoScreen(),
          Rotas.chat: (context) => ChatRouter.page(),
          Rotas.chatEspecifico: (context) => ChatEspecificoRouter.page(),
          Rotas.login: (context) => LoginRouter.page(),
          Rotas.register: (context) => RegisterRouter.page(),
          Rotas.termosPolitica: (context) => TermosPoliticaScreen(),
          Rotas.registerClientEmployee: (context) =>
              RegisterClientEmployeeScreen(),
          Rotas.receberCodigo: (context) => ReceberCodigoRedefinirSenhaScreen(),
          Rotas.redefinirSenha: (context) => RedefinirSenhaScreen(),
          Rotas.clientCriarPedido: (context) => ClientCriarPedidoRouter.page(),
          Rotas.clientPedidos: (context) => ClientPedidosRouter.page(),
        },
      ),
    );
  }
}
