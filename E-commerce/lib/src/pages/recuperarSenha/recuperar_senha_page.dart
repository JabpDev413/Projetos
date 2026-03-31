import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/src/pages/recuperarSenha/informar_senha_nova.dart';
import 'package:ecommerce/src/pages/recuperarSenha/widgets/widget_recuperar_senha_android.dart';
import 'package:ecommerce/src/pages/recuperarSenha/widgets/widget_recuperar_senha_web.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:provider/provider.dart';

class RecuperarSenhaPage extends StatefulWidget {
  const RecuperarSenhaPage({super.key});

  @override
  State<RecuperarSenhaPage> createState() => _RecuperarSenhaPageState();
}

class _RecuperarSenhaPageState extends State<RecuperarSenhaPage> {
  bool isSuccess = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !isSuccess
          ? AppBar(title: const Text(''), backgroundColor: Colors.transparent)
          : null,
      body: SafeArea(child: _buildPlatformLoading()),
    );
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetRecuperarSenhaWeb(
        onPressedEnviarEmail: () {
          if (isSuccess) {
            // navegarPaginaInformarSenhaNova();
            Navigator.of(context).pushNamed(Rotas.recuperarSenhaTemporario);
          }
          setState(() {
            isSuccess = !isSuccess;
          });
        },
        isSuccess: isSuccess,
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetRecuperarSenhaAndroid(
      onPressedEnviarEmail: () {
        if (isSuccess) {
          // navegarPaginaInformarSenhaNova();
          Navigator.of(context).pushNamed(Rotas.recuperarSenhaTemporario);
        }
        setState(() {
          isSuccess = !isSuccess;
        });
      },
      isSuccess: isSuccess,
    );
  }

  void navegarPaginaInformarSenhaNova({String? email}) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of(context, listen: false),
          child: InformarSenhaNova(email: email),
        ),
      ),
    );
    // controller.refreshCarga();
  }
}
