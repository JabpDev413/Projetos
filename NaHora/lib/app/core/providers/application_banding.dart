import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/categorias/categorias_controller.dart';
import 'package:nahora/app/src/admin/categorias/categorias_repository.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_controller.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_repository.dart';
import 'package:nahora/app/src/admin/login/login_adm_controller.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_controller.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_repository.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_controller.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_repository.dart';
import 'package:nahora/app/src/admin/produto/produto_controller.dart';
import 'package:nahora/app/src/admin/produto/produto_repository.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_controller.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_repository.dart';
import 'package:nahora/app/src/client/page/home/home_controller.dart';
import 'package:nahora/app/src/client/page/login/login_controller.dart';
import 'package:nahora/app/src/client/page/login/login_repository.dart';
import 'package:nahora/app/src/client/page/menu/menu_controllers.dart';
import 'package:nahora/app/src/client/page/home/home_repository.dart';
import 'package:nahora/app/src/client/page/menu/menu_repository.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_controller.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_repository.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_controller.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_repository.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_controller.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_repository.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_controller.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_repository.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_controller.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_repository.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_controller.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_repository.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_controller.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_repository.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_chanel_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApplicationBanding extends StatelessWidget {
  final Widget child;
  const ApplicationBanding({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (snapshot.data == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return MultiProvider(
          providers: [
            Provider<SharedPreferences>(create: (context) => snapshot.data!),
            Provider(create: (context) => RestClient()),
            ChangeNotifierProvider(
              create: (context) =>
                  AuthProvider(sharedPreferences: snapshot.data!),
            ),
            ChangeNotifierProvider(
              create: (context) => WebSocketProvider(
                authProvider: AuthProvider(sharedPreferences: snapshot.data!),
              ),
            ),
            ChangeNotifierProvider(
              create: (context) =>
                  AdmProvider(sharedPreferences: snapshot.data!),
            ),
            Provider(
              create: (context) =>
                  LoginRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  RegistrarRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  HomeRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  MenuRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  SacolaRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  PagamentoRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  PedidosRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  FavoritoRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  PerfilRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  NotificacaoRepository(restClient: context.read<RestClient>()),
            ),
            //todos-----------------------------------------------------------//
            BlocProvider(
              create: (context) => LoginController(
                LoginRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => RegistrarController(
                RegistrarRepository(restClient: context.read<RestClient>()),
              ),
            ),

            BlocProvider(
              create: (context) => HomeController(
                HomeRepository(restClient: context.read<RestClient>()),
              ),
            ),

            BlocProvider(
              create: (context) => MenuControllers(
                MenuRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => SacolaController(
                SacolaRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => PagamentoController(
                PagamentoRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => PedidosController(
                PedidosRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => FavoritoController(
                FavoritoRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => PerfilController(
                PerfilRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => NotificacaoController(
                NotificacaoRepository(restClient: context.read<RestClient>()),
              ),
            ),
            //!---------------------------------ADM---------------------------//
            ChangeNotifierProvider(
              create: (context) => WebSocketChanelProvider(
                authProvider: AdmProvider(sharedPreferences: snapshot.data!),
              ),
            ),

            BlocProvider(
              create: (context) => LoginAdmController(
                LoginRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => DashboardController(
                DashboardRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => ProdutoController(
                ProdutoRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => CategoriasController(
                CategoriasRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => PagamentosController(
                PagamentosRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => AdmPerfilController(
                AdmPerfilRepository(restClient: context.read<RestClient>()),
              ),
            ),
            //todos-----------------------------------------------------------//
            Provider(
              create: (context) =>
                  DashboardRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  ProdutoRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  CategoriasRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  PagamentosRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  AdmPerfilRepository(restClient: context.read<RestClient>()),
            ),
            //!---------------------------------ENTREGADOR--------------------//
            BlocProvider(
              create: (context) => EntregadorController(
                EntregadorRepository(restClient: context.read<RestClient>()),
              ),
            ),
            //todos-----------------------------------------------------------//
            Provider(
              create: (context) =>
                  EntregadorRepository(restClient: context.read<RestClient>()),
            ),
          ],
          child: child,
        );
      },
    );
  }
}
