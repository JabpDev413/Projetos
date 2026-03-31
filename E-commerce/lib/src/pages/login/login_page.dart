import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/src/pages/login/widgets/widget_login_android.dart';
import 'package:ecommerce/src/pages/login/widgets/widget_login_web.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildPlatformLoading()));
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetLoginWeb(
        onPressedCriarConta: () {
          Navigator.pushNamed(context, Rotas.register);
        },
        onPressedEsqueciSenha: () {
          Navigator.pushNamed(context, Rotas.recuperarSenha);
        },
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetLoginAndroid(
      onPressedCriarConta: () {
        Navigator.pushNamed(context, Rotas.register);
      },
      onPressedEsqueciSenha: () {
        Navigator.pushNamed(context, Rotas.recuperarSenha);
      },
    );
  }
}
