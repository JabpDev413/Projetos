import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/pages/recuperarSenha/informar_senha_nova.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_controller.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_state.dart';
import 'package:ecommerce/src/pages/recuperarSenha/widgets/widget_recuperar_senha_android.dart';
import 'package:ecommerce/src/pages/recuperarSenha/widgets/widget_recuperar_senha_web.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class RecuperarSenhaPage extends StatefulWidget {
  const RecuperarSenhaPage({super.key});

  @override
  State<RecuperarSenhaPage> createState() => _RecuperarSenhaPageState();
}

class _RecuperarSenhaPageState
    extends BaseState<RecuperarSenhaPage, RecuperarSenhaController> {
  final emailController = TextEditingController();
  final code1Controller = TextEditingController();
  final code2Controller = TextEditingController();
  final code3Controller = TextEditingController();
  final code4Controller = TextEditingController();
  bool isSuccess = true;
  final code1Focus = FocusNode();
  final code2Focus = FocusNode();
  final code3Focus = FocusNode();
  final code4Focus = FocusNode();

  @override
  void dispose() {
    emailController.dispose();
    code1Controller.dispose();
    code2Controller.dispose();
    code3Controller.dispose();
    code4Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: controller.state.resetCode.email.isEmpty
          ? AppBar(title: const Text(''), backgroundColor: Colors.transparent)
          : null,
      body: BlocConsumer<RecuperarSenhaController, RecuperarSenhaState>(
        listener: (context, state) {
          switch (state.status) {
            case RecuperarSenhaStatus.loading:
              showLoader();
              break;
            case RecuperarSenhaStatus.success:
              hideLoader();
              isSuccess
                  ? showSuccess("Código enviado com sucesso!", _getAlignment())
                  : navegarPaginaInformarSenhaNova(
                      email: controller.state.resetCode.email,
                    );
              break;
            case RecuperarSenhaStatus.error:
              hideLoader();
              showError(
                state.errorMessage ?? "Erro ao registrar. Tente novamente.",
                _getAlignment(),
              );
              break;
            default:
          }
        },
        builder: (context, state) {
          return SafeArea(child: _buildPlatformLoading());
        },
      ),
    );
  }

  Widget _buildPlatformLoading() {
    final width = MediaQuery.of(context).size.width;
    // 1. Verificação PRIORITÁRIA: WEB
    if (width < 850) {
      return WidgetRecuperarSenhaAndroid(
        onPressedEnviarEmail: () async {
          recuperarSenha();
        },
        isSuccess: controller.state.resetCode.email.isNotEmpty,
        emailController: emailController,
        code1Controller: code1Controller,
        code2Controller: code2Controller,
        code3Controller: code3Controller,
        code4Controller: code4Controller,

        code1Focus: code1Focus,
        code2Focus: code2Focus,
        code3Focus: code3Focus,
        code4Focus: code4Focus,
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetRecuperarSenhaWeb(
      onPressedEnviarEmail: () async {
        recuperarSenha();
      },
      isSuccess: controller.state.resetCode.email.isNotEmpty,
      emailController: emailController,
      code1Controller: code1Controller,
      code2Controller: code2Controller,
      code3Controller: code3Controller,
      code4Controller: code4Controller,
      code1Focus: code1Focus,
      code2Focus: code2Focus,
      code3Focus: code3Focus,
      code4Focus: code4Focus,
    );
  }

  void navegarPaginaInformarSenhaNova({String? email}) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<RecuperarSenhaController>(context, listen: false),
          child: InformarSenhaNova(email: email),
        ),
      ),
    );
    // controller.refreshCarga();
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  void recuperarSenha() async {
    if (controller.state.resetCode.email.isNotEmpty) {
      if (code1Controller.text.isEmpty ||
          code2Controller.text.isEmpty ||
          code3Controller.text.isEmpty ||
          code4Controller.text.isEmpty) {
        showError("Informe todos os digitos do código", _getAlignment());
        return;
      }
      String codeString =
          code1Controller.text +
          code2Controller.text +
          code3Controller.text +
          code4Controller.text;
      int code = int.tryParse(codeString) ?? 0;
      final response = await controller.verificarCode(
        controller.state.resetCode.email,
        code,
      );
      if (response) {
        setState(() {
          isSuccess = false;
        });
      } else {
        return;
      }
    } else {
      if (emailController.text.isNotEmpty) {
        await controller.resetPasswordCode(emailController.text);
      } else {
        showError("Por favor, insira um email válido.", _getAlignment());
      }
    }
  }
}
