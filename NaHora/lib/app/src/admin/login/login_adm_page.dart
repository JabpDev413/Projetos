// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/login/login_adm_controller.dart';
import 'package:nahora/app/src/admin/login/login_adm_state.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:provider/provider.dart';

class LoginAdmPage extends StatefulWidget {
  const LoginAdmPage({super.key});

  @override
  State<LoginAdmPage> createState() => _LoginAdmPageState();
}

class _LoginAdmPageState extends BaseState<LoginAdmPage, LoginAdmController> {
  bool passwordVisibility = false;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        bool isMobile = c.maxWidth < 1000;
        return Scaffold(
          body: BlocConsumer<LoginAdmController, LoginAdmState>(
            listener: (context, state) {
              state.status.matchAny(
                any: hideLoader,
                loading: showLoader,
                loaded: hideLoader,
                refresh: hideLoader,
                atualizaSacola: hideLoader,
                success: hideLoader,
                failure: () {
                  showError(state.errorMessage ?? 'INTERNAL_ERROR');
                  hideLoader();
                },
              );
            },
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          ImageConstants.burger,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "DeliveryAdmin",
                          style: context.cusotomFontes.textBold.copyWith(
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Acesse seu painel de gestão",
                          style: context.cusotomFontes.textRegular.copyWith(
                            fontSize: 14,
                            color: ColorsConstants.primaryColor.withOpacity(
                              0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Container(
                      height: context.percentHeight(0.35),
                      width: isMobile == false
                          ? context.percentWidth(0.3)
                          : context.percentWidth(0.4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: ColorsConstants.primaryColor.withOpacity(0.3),
                        ),
                        color: ColorsConstants.black.withOpacity(0.9),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 24),

                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: TextField(
                                decoration: InputDecoration(
                                  labelText: "E-mail",
                                ),
                                controller: emailController,
                                focusNode: emailFocus,
                                onSubmitted: (value) {
                                  if (value.isEmpty) {
                                    showError(
                                      "Informe seu e-mail para realizar login",
                                    );
                                    emailFocus.requestFocus();
                                    return;
                                  } else {
                                    passwordFocus.requestFocus();
                                  }
                                },
                              ),
                            ),
                            const SizedBox(height: 24),

                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: TextField(
                                obscureText: passwordVisibility,
                                decoration: InputDecoration(
                                  labelText: "Senha",
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        passwordVisibility =
                                            !passwordVisibility;
                                      });
                                    },
                                    icon: Icon(
                                      passwordVisibility
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                  ),
                                ),
                                controller: passwordController,
                                focusNode: passwordFocus,
                                onSubmitted: (value) {
                                  if (value.isEmpty) {
                                    showError(
                                      "Informe sua senha para realizar login",
                                    );
                                    passwordFocus.requestFocus();
                                    return;
                                  } else {
                                    login();
                                  }
                                },
                              ),
                            ),
                            SizedBox(
                              width: isMobile == false
                                  ? context.percentWidth(0.3)
                                  : context.percentWidth(0.4),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    "Esqueceu a senha?",
                                    style: context.cusotomFontes.textItalic
                                        .copyWith(
                                          color: ColorsConstants.laranja,
                                          fontSize: 14,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    ColorsConstants.laranja,
                                  ),
                                ),
                                onPressed: () async {
                                  await login();
                                },
                                child: Text(
                                  "Entrar",
                                  style: context.cusotomFontes.textBold
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                ),
                              ),
                            ),
                            Visibility(
                              visible: false,
                              child: const SizedBox(height: 24),
                            ),
                            Visibility(
                              visible: false,
                              child: SizedBox(
                                width: isMobile == false
                                    ? context.percentWidth(0.3)
                                    : context.percentWidth(0.4),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Não tem uma conta?",
                                      style: context.cusotomFontes.textRegular
                                          .copyWith(
                                            color: ColorsConstants.primaryColor
                                                .withOpacity(0.4),
                                          ),
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      child: Text(
                                        "Criar Conta?",
                                        style: context.cusotomFontes.textBold
                                            .copyWith(
                                              color: ColorsConstants.laranja,
                                              fontSize: 14,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Future<void> login() async {
    if (emailController.text.isEmpty) {
      showError("E-mail obrigatorio");
      emailFocus.requestFocus();
      return;
    }
    if (passwordController.text.isEmpty) {
      showError("Senha obrigatoria");
      passwordFocus.requestFocus();
      return;
    }

    final response = await controller.login(
      emailController.text,
      passwordController.text,
    );

    if (response != null && response.isNotEmpty) {
      UsuarioModel usuarioModel = UsuarioModel(
        id: response['id'],
        nome: response['nome'],
        endereco: response['endereco'],
        email: response['email'],
      );
      String token = response['token'];

      if (!mounted) return;

      final admProvider = Provider.of<AdmProvider>(context, listen: false);
      await admProvider.salvarToken(token, usuarioModel);

      if (admProvider.isAuth) {
        // O segredo: Use o Navigator após garantir que o contexto está estável
        // Se o erro persistir, use o 'SchedulerBinding' ou um Future.microtask
        Future.microtask(() {
          if (!mounted) return;
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(Rotas.homeAdm, (route) => false);
        });
      } else {
        showError('Falha ao autenticar usuário');
      }
    } else {
      showError('Falha ao autenticar usuário');
    }
  }
}
