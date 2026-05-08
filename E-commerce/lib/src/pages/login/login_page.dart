import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/request/usuario_login_dto_request.dart';
import 'package:ecommerce/src/pages/login/login_controller.dart';
import 'package:ecommerce/src/pages/login/login_state.dart';
import 'package:ecommerce/src/pages/login/widgets/widget_login_android.dart';
import 'package:ecommerce/src/pages/login/widgets/widget_login_web.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends BaseState<LoginPage, LoginController> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  bool obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginController, LoginState>(
        listener: (context, state) {
          switch (state.status) {
            case LoginStatus.loading:
              showLoader();
              break;
            case LoginStatus.success:
              if (state.userToken != null) {
                Provider.of<AuthProvider>(
                  context,
                  listen: false,
                ).setAuthData(usuario: state.userToken!);
              }
              hideLoader();
              showSuccess("Login realizado com sucesso!", _getAlignment());
              if (Provider.of<AuthProvider>(
                    context,
                    listen: false,
                  ).role?.name ==
                  "CUSTOMER") {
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
            case LoginStatus.error:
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
      return WidgetLoginAndroid(
        onPressedCriarConta: () {
          Navigator.pushNamed(context, Rotas.register);
        },
        onPressedEsqueciSenha: () {
          Navigator.pushNamed(context, Rotas.recuperarSenha);
        },
        emailController: emailController,
        passwordController: passwordController,
        formKey: formKey,
        emailFocusNode: emailFocusNode,
        passwordFocusNode: passwordFocusNode,
        obscurePassword: obscurePassword,
        onPressedPasswordVisibility: () {
          setState(() {
            obscurePassword = !obscurePassword;
          });
        },
        onPressedLogin: () async {
          await _onLoginPressed();
        },
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetLoginWeb(
      onPressedCriarConta: () {
        Navigator.pushNamed(context, Rotas.register);
      },
      onPressedEsqueciSenha: () {
        Navigator.pushNamed(context, Rotas.recuperarSenha);
      },
      emailController: emailController,
      passwordController: passwordController,
      formKey: formKey,
      emailFocusNode: emailFocusNode,
      passwordFocusNode: passwordFocusNode,
      obscurePassword: obscurePassword,
      onPressedPasswordVisibility: () {
        setState(() {
          obscurePassword = !obscurePassword;
        });
      },
      onPressedLogin: () async {
        await _onLoginPressed();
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

  Future<void> _onLoginPressed() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      showError("Preencha todos os campos para continuar.", _getAlignment());
      return;
    }
    if (formKey.currentState?.validate() ?? false) {
      UsuarioLoginDtoRequest loginRequest = UsuarioLoginDtoRequest(
        email: emailController.text,
        password: passwordController.text,
      );
      await controller.login(loginRequest);
    }
  }
}
