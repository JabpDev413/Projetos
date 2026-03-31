import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/pages/register/register_controller.dart';
import 'package:ecommerce/src/pages/register/register_page.dart';
import 'package:ecommerce/src/pages/register/register_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterRouter {
  RegisterRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<RegisterController>(
        create: (context) =>
            RegisterController(context.read<RegisterRepository>()),
      ),
      Provider<RegisterRepository>(
        create: (context) =>
            RegisterRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const RegisterPage(),
  );
}
