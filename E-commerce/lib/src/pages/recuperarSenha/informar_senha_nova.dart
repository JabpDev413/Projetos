// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_controller.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_state.dart';
import 'package:ecommerce/src/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';

class InformarSenhaNova extends StatefulWidget {
  final String? email;
  const InformarSenhaNova({super.key, this.email});

  @override
  State<InformarSenhaNova> createState() => _InformarSenhaNovaState();
}

class _InformarSenhaNovaState
    extends BaseState<InformarSenhaNova, RecuperarSenhaController> {
  final passwordController = TextEditingController();
  bool isPasswordVisibility = true;

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RecuperarSenhaController, RecuperarSenhaState>(
        listener: (context, state) {
          switch (state.status) {
            case RecuperarSenhaStatus.loading:
              showLoader();
              break;
            case RecuperarSenhaStatus.success:
              hideLoader();
              showSuccess(
                "Sua senha foi alterada com sucesso",
                _getAlignment(),
              );
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Rotas.login, (route) => false);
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
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      double larguraTela = MediaQuery.of(context).size.width;
      larguraTela = larguraTela > 600 ? 500 : larguraTela * 0.5;
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.backgroundWidgetColor,
              ),
              alignment: Alignment.center,

              child: Text(
                "W",
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.primaryColor
                      : CustomColors.backgroundColor,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              "Informar nova senha",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Digite sua nova senha para continuar",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: larguraTela,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.primaryColor
                    : CustomColors.backgroundColor,
                border: Border.all(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.screenColor.withOpacity(0.3)
                      : CustomColors.primaryColor.withOpacity(0.3),
                  width: 0.5,
                ),
              ),
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Nova senha",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ThemeSistema().temaSistema(context)
                            ? CustomColors.backgroundColor
                            : CustomColors.primaryColor,
                      ),
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        hintText: "Digite sua nova senha",
                        hintStyle: TextStyle(
                          color: ThemeSistema().temaSistema(context)
                              ? CustomColors.screenColor
                              : CustomColors.primaryColor.withOpacity(0.7),
                          fontSize: 14,
                        ),
                        counterText: "",
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          size: 18,
                          color: ThemeSistema().temaSistema(context)
                              ? CustomColors.screenColor
                              : CustomColors.primaryColor.withOpacity(0.7),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisibility = !isPasswordVisibility;
                            });
                          },
                          icon: Icon(
                            isPasswordVisibility
                                ? Icons.visibility_off_outlined
                                : Icons.visibility,
                            size: 18,
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                          ),
                        ),
                      ),
                      cursorHeight: 20,
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      obscureText: isPasswordVisibility,
                    ),

                    const SizedBox(height: 24),
                    CustomElevatedButton(
                      titleButton: "Salvar nova senha",
                      width: double.infinity,
                      height: 50,
                      onPressed: () async {
                        if (passwordController.text.isEmpty) {
                          showError("Informe sua nova senha", _getAlignment());
                          return;
                        }
                        await controller.resetPassowrd(
                          controller.state.resetCode.email,
                          passwordController.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.backgroundWidgetColor,
              ),
              alignment: Alignment.center,

              child: Text(
                "A",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.primaryColor
                      : CustomColors.backgroundColor,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              "Informar nova senha",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Digite sua nova senha para continuar",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: context.percentWidth(0.8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.primaryColor.withOpacity(0.1)
                    : CustomColors.backgroundColor,
                border: Border.all(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.screenColor.withOpacity(0.5)
                      : CustomColors.primaryColor.withOpacity(0.3),
                  width: 0.5,
                ),
              ),
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Nova senha",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: ThemeSistema().temaSistema(context)
                            ? CustomColors.backgroundColor
                            : CustomColors.primaryColor,
                      ),
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        hintText: "Digite sua nova senha",
                        hintStyle: TextStyle(
                          color: ThemeSistema().temaSistema(context)
                              ? CustomColors.screenColor
                              : CustomColors.primaryColor.withOpacity(0.7),
                          fontSize: 14,
                        ),

                        counterText: "",
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          size: 18,
                          color: ThemeSistema().temaSistema(context)
                              ? CustomColors.screenColor
                              : CustomColors.primaryColor.withOpacity(0.7),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              isPasswordVisibility = !isPasswordVisibility;
                            });
                          },
                          icon: Icon(
                            isPasswordVisibility
                                ? Icons.visibility_off_outlined
                                : Icons.visibility,
                            size: 18,
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                          ),
                        ),
                      ),
                      cursorHeight: 20,
                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      obscureText: isPasswordVisibility,
                    ),

                    const SizedBox(height: 24),
                    CustomElevatedButton(
                      titleButton: "Salvar nova senha",
                      width: double.infinity,
                      height: 50,
                      onPressed: () async {
                        if (passwordController.text.isEmpty) {
                          showError("Informe sua nova senha", _getAlignment());
                          return;
                        }
                        await controller.resetPassowrd(
                          controller.state.resetCode.email,
                          passwordController.text,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }
}
