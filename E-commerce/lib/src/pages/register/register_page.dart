import 'package:ecommerce/src/pages/register/widgets/widget_cadastro_android.dart';
import 'package:ecommerce/src/pages/register/widgets/widget_cadastro_web.dart';
import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart' show kIsWeb;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isCliente = true;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SafeArea(child: _buildPlatformLoading()));
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetCadastroWeb(
        isCliente: isCliente,
        formKey: formKey,
        onTapCliente: () {
          setState(() {
            isCliente = true;
          });
        },
        onTapVendedor: () {
          setState(() {
            isCliente = false;
          });
        },
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetCadastroAndroid(
      isCliente: isCliente,
      formKey: formKey,
      onTapCliente: () {
        setState(() {
          isCliente = true;
        });
      },
      onTapVendedor: () {
        setState(() {
          isCliente = false;
        });
      },
    );
  }
}
