// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class WidgetLoginAndroid extends StatelessWidget {
  final void Function()? onPressedCriarConta;
  final void Function()? onPressedEsqueciSenha;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;
  final FocusNode emailFocusNode;
  final FocusNode passwordFocusNode;
  final bool obscurePassword;
  final void Function()? onPressedPasswordVisibility;
  final void Function()? onPressedLogin;
  const WidgetLoginAndroid({
    super.key,
    this.onPressedCriarConta,
    this.onPressedEsqueciSenha,
    required this.emailController,
    required this.passwordController,
    required this.formKey,
    required this.emailFocusNode,
    required this.passwordFocusNode,
    required this.obscurePassword,
    this.onPressedPasswordVisibility,
    this.onPressedLogin,
  });

  @override
  Widget build(BuildContext context) {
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
              "Bem-vindo de volta",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
              ),
            ),
            Text(
              "Faça login para continuar",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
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
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "E-mail",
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
                          hintText: "Digite seu e-mail",
                          hintStyle: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                            fontSize: 14,
                          ),
                          counterText: "",
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            size: 18,
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                          ),
                        ),
                        cursorHeight: 20,
                        controller: emailController,
                        focusNode: emailFocusNode,
                        onFieldSubmitted: (value) =>
                            passwordFocusNode.requestFocus(),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Senha",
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
                          hintText: "Digite sua senha",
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
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 18,
                              color: ThemeSistema().temaSistema(context)
                                  ? CustomColors.screenColor
                                  : CustomColors.primaryColor.withOpacity(0.7),
                            ),
                            onPressed: onPressedPasswordVisibility,
                          ),
                        ),
                        cursorHeight: 20,
                        controller: passwordController,
                        focusNode: passwordFocusNode,
                        onFieldSubmitted: (value) => onPressedLogin?.call(),
                        obscureText: obscurePassword,
                        textInputAction: TextInputAction.done,
                      ),
                      const SizedBox(height: 14),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: onPressedEsqueciSenha,
                          child: Text(
                            "Esqueci minha senha?",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: ThemeSistema().temaSistema(context)
                                  ? CustomColors.backgroundColor
                                  : Colors.blueAccent.withOpacity(0.9),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      CustomElevatedButton(
                        titleButton: "Entrar",
                        width: double.infinity,
                        height: 50,
                        onPressed: onPressedLogin,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Não tem uma conta?",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ThemeSistema().temaSistema(context)
                        ? CustomColors.backgroundColor
                        : CustomColors.primaryColor,
                  ),
                ),
                const SizedBox(width: 8),
                TextButton(
                  onPressed: onPressedCriarConta,
                  child: Text(
                    "Cadastre-se",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.backgroundColor
                          : CustomColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
