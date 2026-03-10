import 'package:flutter/widgets.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/login/login_controller.dart';
import 'package:nahora/app/src/client/page/login/login_page.dart';
import 'package:nahora/app/src/client/page/login/login_repository.dart';
import 'package:provider/provider.dart';

class LoginRouter {
  LoginRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<LoginController>(
        create: (context) => LoginController(context.read<LoginRepository>()),
      ),
      Provider<LoginRepository>(
        create: (context) =>
            LoginRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const LoginPage(),
  );
}
