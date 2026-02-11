import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/rest_client/rest_client.dart';
import 'package:innamoratoapp/src/pages/home/home_controller.dart';
import 'package:innamoratoapp/src/pages/home/home_repository.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_controller.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_repository.dart';
import 'package:innamoratoapp/src/pages/register/registrar_controller.dart';
import 'package:innamoratoapp/src/pages/register/registrar_repository.dart';
import 'package:innamoratoapp/src/providers/auth_provider.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';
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
            Provider<HomeRepository>(
              create: (context) => HomeRepository(restClient: RestClient()),
            ),
            ChangeNotifierProvider(
              create: (context) =>
                  AuthProvider(sharedPreferences: snapshot.data!),
            ),

            ChangeNotifierProvider(
              create: (context) => WebSocketProvider(
                authProvider: AuthProvider(sharedPreferences: snapshot.data!),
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
              create: (context) => PedidosController(
                PedidosRepository(restClient: context.read<RestClient>()),
              ),
            ),
          ],
          child: child,
        );
      },
    );
  }
}
