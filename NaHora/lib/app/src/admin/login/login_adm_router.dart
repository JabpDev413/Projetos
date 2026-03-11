import 'package:flutter/widgets.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/admin/login/login_adm_controller.dart';
import 'package:nahora/app/src/admin/login/login_adm_page.dart';
import 'package:nahora/app/src/client/page/login/login_repository.dart';
import 'package:provider/provider.dart';

class LoginAdmRouter {
  LoginAdmRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<LoginAdmController>(
        create: (context) =>
            LoginAdmController(context.read<LoginRepository>()),
      ),
      Provider<LoginRepository>(
        create: (context) =>
            LoginRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const LoginAdmPage(),
  );
}
