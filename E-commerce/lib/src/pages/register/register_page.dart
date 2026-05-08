import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';
import 'package:ecommerce/src/pages/register/register_controller.dart';
import 'package:ecommerce/src/pages/register/register_state.dart';
import 'package:ecommerce/src/pages/register/widgets/widget_cadastro_android.dart';
import 'package:ecommerce/src/pages/register/widgets/widget_cadastro_web.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends BaseState<RegisterPage, RegisterController> {
  bool isCliente = true;
  final formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final taxIdController = TextEditingController();
  final avatarController = TextEditingController();
  final nomeLojaController = TextEditingController();

  final nomeFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final taxIdFocus = FocusNode();
  final avatarFocus = FocusNode();
  final nomeLojaFocus = FocusNode();

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    passwordController.dispose();
    taxIdController.dispose();
    avatarController.dispose();
    nomeLojaController.dispose();
    nomeFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    taxIdFocus.dispose();
    avatarFocus.dispose();
    nomeLojaFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegisterController, RegisterState>(
        listener: (context, state) {
          switch (state.status) {
            case RegisterStatus.loading:
              showLoader();
              break;
            case RegisterStatus.success:
              if (state.userToken != null) {
                Provider.of<AuthProvider>(
                  context,
                  listen: false,
                ).setAuthData(usuario: state.userToken!);
              }
              hideLoader();
              showSuccess("Registro realizado com sucesso!", _getAlignment());
              if (isCliente) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Rotas.homeCustomer,
                  (route) => false,
                );
              } else {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Rotas.homeSeller,
                  (route) => false,
                );
              }
              break;
            case RegisterStatus.error:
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
        nomeController: nomeController,
        emailController: emailController,
        passwordController: passwordController,
        taxIdController: taxIdController,
        avatarController: avatarController,
        nomeLojaController: nomeLojaController,
        nomeFocus: nomeFocus,
        emailFocus: emailFocus,
        passwordFocus: passwordFocus,
        taxIdFocus: taxIdFocus,
        avatarFocus: avatarFocus,
        nomeLojaFocus: nomeLojaFocus,
        isPasswordVisible: isPasswordVisible,
        onPressedPasswordVisibility: () {
          setState(() {
            isPasswordVisible = !isPasswordVisible;
          });
        },
        onPressedRegister: () async {
          await _register();
        },
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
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
      nomeController: nomeController,
      emailController: emailController,
      passwordController: passwordController,
      taxIdController: taxIdController,
      avatarController: avatarController,
      nomeLojaController: nomeLojaController,
      nomeFocus: nomeFocus,
      emailFocus: emailFocus,
      passwordFocus: passwordFocus,
      taxIdFocus: taxIdFocus,
      avatarFocus: avatarFocus,
      nomeLojaFocus: nomeLojaFocus,
      isPasswordVisible: isPasswordVisible,
      onPressedPasswordVisibility: () {
        setState(() {
          isPasswordVisible = !isPasswordVisible;
        });
      },
      onPressedRegister: () async {
        await _register();
      },
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  Future<void> _register() async {
    if (isCliente) {
      if (nomeController.text.isEmpty) {
        showError("O campo nome é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(nomeFocus);
        return;
      }
      if (emailController.text.isEmpty) {
        showError("O campo email é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(emailFocus);
        return;
      }
      if (passwordController.text.isEmpty) {
        showError("O campo senha é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(passwordFocus);
        return;
      }
      taxIdController.text = '';
      avatarController.text = '';
      nomeLojaController.text = '';
    } else {
      if (nomeController.text.isEmpty) {
        showError("O campo nome é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(nomeFocus);
        return;
      }
      if (emailController.text.isEmpty) {
        showError("O campo email é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(emailFocus);
        return;
      }
      if (passwordController.text.isEmpty) {
        showError("O campo senha é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(passwordFocus);
        return;
      }
      if (taxIdController.text.isEmpty) {
        showError("O campo CNPJ é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(taxIdFocus);
        return;
      }
      if (nomeLojaController.text.isEmpty) {
        showError("O campo nome da loja é obrigatório", _getAlignment());
        FocusScope.of(context).requestFocus(nomeLojaFocus);
        return;
      }
      avatarController.text = '';
    }
    if (formKey.currentState?.validate() ?? false) {
      final body = UsuarioRegistroDtoRequest(
        name: nomeController.text,
        email: emailController.text,
        password: passwordController.text,
        taxId: taxIdController.text,
        avatar: avatarController.text,
        nomeLoja: nomeLojaController.text,
        role: isCliente,
        endereco: '',
        telefone: '',
        alertEmail: true,
        alertPushNotification: true,
      );
      await controller.register(body);
    }
  }
}
