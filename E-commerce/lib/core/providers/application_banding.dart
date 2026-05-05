import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_controller.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_repository.dart';
import 'package:ecommerce/src/pages/login/login_controller.dart';
import 'package:ecommerce/src/pages/login/login_repository.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_controller.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_repository.dart';
import 'package:ecommerce/src/pages/register/register_controller.dart';
import 'package:ecommerce/src/pages/register/register_repository.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_repository.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
            // ChangeNotifierProvider(
            //   create: (context) => WebSocketProvider(
            //     authProvider: AuthProvider(sharedPreferences: snapshot.data!),
            //   ),
            // ),
            Provider(
              create: (context) =>
                  RegisterRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) =>
                  LoginRepository(restClient: context.read<RestClient>()),
            ),
            Provider(
              create: (context) => RecuperarSenhaRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            Provider(
              create: (context) => ProdutosSellerRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            Provider(
              create: (context) => ConfiguracaoSellerRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            Provider(
              create: (context) => DashboardSellerRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            Provider(
              create: (context) => PedidosSellerRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            Provider(
              create: (context) => DashboardCustomerRepository(
                restClient: context.read<RestClient>(),
              ),
            ),
            //!-----------------------------------------------------------------
            BlocProvider(
              create: (context) => RegisterController(
                RegisterRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => LoginController(
                LoginRepository(restClient: context.read<RestClient>()),
              ),
            ),
            BlocProvider(
              create: (context) => RecuperarSenhaController(
                RecuperarSenhaRepository(
                  restClient: context.read<RestClient>(),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => ProdutosSellerController(
                ProdutosSellerRepository(
                  restClient: context.read<RestClient>(),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => ConfiguracaoSellerController(
                ConfiguracaoSellerRepository(
                  restClient: context.read<RestClient>(),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => DashboardSellerController(
                DashboardSellerRepository(
                  restClient: context.read<RestClient>(),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => PedidosSellerController(
                PedidosSellerRepository(restClient: context.read<RestClient>()),
              ),
            ),

            BlocProvider(
              create: (context) => DashboardCustomerController(
                DashboardCustomerRepository(
                  restClient: context.read<RestClient>(),
                ),
              ),
            ),
          ],

          child: child,
        );
      },
    );
  }
}
