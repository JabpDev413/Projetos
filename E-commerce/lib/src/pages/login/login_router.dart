import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/pages/login/login_controller.dart';
import 'package:ecommerce/src/pages/login/login_page.dart';
import 'package:ecommerce/src/pages/login/login_repository.dart';
import 'package:flutter/material.dart';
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
