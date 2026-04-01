// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/helpers/cpf_cnpj_input_formatter.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/widgets/custom_cadastro_user_seletor.dart';
import 'package:ecommerce/src/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WidgetCadastroAndroid extends StatelessWidget {
  final bool isCliente;
  final void Function()? onTapCliente;
  final void Function()? onTapVendedor;
  final GlobalKey<FormState> formKey;

  final bool isPasswordVisible;

  final TextEditingController nomeController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController taxIdController;
  final TextEditingController avatarController;
  final TextEditingController nomeLojaController;

  final FocusNode nomeFocus;
  final FocusNode emailFocus;
  final FocusNode passwordFocus;
  final FocusNode taxIdFocus;
  final FocusNode avatarFocus;
  final FocusNode nomeLojaFocus;

  final void Function()? onPressedPasswordVisibility;
  final void Function()? onPressedRegister;
  const WidgetCadastroAndroid({
    super.key,
    required this.isCliente,
    this.onTapCliente,
    this.onTapVendedor,
    required this.formKey,
    required this.isPasswordVisible,
    required this.nomeController,
    required this.emailController,
    required this.passwordController,
    required this.taxIdController,
    required this.avatarController,
    required this.nomeLojaController,
    required this.nomeFocus,
    required this.emailFocus,
    required this.passwordFocus,
    required this.taxIdFocus,
    required this.avatarFocus,
    required this.nomeLojaFocus,
    this.onPressedPasswordVisibility,
    this.onPressedRegister,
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
              "Criar conta",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
              ),
            ),
            Text(
              "Comece com sua conta gratuita",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.backgroundColor
                    : CustomColors.primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            CustomCadastroUserSeletor(
              isCliente: isCliente,
              onTapCliente: onTapCliente,
              onTapVendedor: onTapVendedor,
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
                      ? CustomColors.screenColor.withOpacity(0.3)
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
                        "Nome Completo",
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
                          hintText: "Digite seu nome completo",
                          hintStyle: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                            fontSize: 14,
                          ),
                          counterText: "",
                          prefixIcon: Icon(
                            Icons.person_outline,
                            size: 18,
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor.withOpacity(0.7),
                          ),
                        ),
                        cursorHeight: 20,
                        controller: nomeController,
                        focusNode: nomeFocus,
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(emailFocus);
                        },
                        textCapitalization: TextCapitalization.words,
                      ),
                      const SizedBox(height: 24),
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
                        focusNode: emailFocus,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(passwordFocus);
                        },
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
                            onPressed: onPressedPasswordVisibility,
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 18,
                              color: ThemeSistema().temaSistema(context)
                                  ? CustomColors.screenColor
                                  : CustomColors.primaryColor.withOpacity(0.7),
                            ),
                          ),
                        ),
                        cursorHeight: 20,
                        controller: passwordController,
                        focusNode: passwordFocus,
                        obscureText: !isPasswordVisible,
                        textInputAction: isCliente
                            ? TextInputAction.done
                            : TextInputAction.next,
                        onFieldSubmitted: (_) {
                          if (isCliente) {
                            FocusScope.of(context).unfocus();
                          } else {
                            FocusScope.of(context).requestFocus(nomeLojaFocus);
                          }
                        },
                        keyboardType: TextInputType.visiblePassword,
                      ),

                      Visibility(
                        visible: !isCliente,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),
                            Text(
                              "Nome da loja",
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
                                hintText: "Digite o nome da sua loja",
                                hintStyle: TextStyle(
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.screenColor
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                  fontSize: 14,
                                ),
                                counterText: "",
                                prefixIcon: Icon(
                                  Icons.storefront_outlined,
                                  size: 18,
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.screenColor
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                ),
                              ),
                              cursorHeight: 20,
                              controller: nomeLojaController,
                              focusNode: nomeLojaFocus,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).requestFocus(taxIdFocus);
                              },
                              keyboardType: TextInputType.name,
                              textCapitalization: TextCapitalization.words,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              "ID (CNPJ/CPF)",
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
                                hintText:
                                    '000.000.000-00 ou 00.000.000/0000-00',
                                hintStyle: TextStyle(
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.screenColor
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                  fontSize: 14,
                                ),
                                counterText: "",
                                prefixIcon: Icon(
                                  Icons.badge_outlined,
                                  size: 18,
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.screenColor
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                ),
                              ),
                              cursorHeight: 20,
                              controller: taxIdController,
                              focusNode: taxIdFocus,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                CpfCnpjInputFormatter(),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                      CustomElevatedButton(
                        titleButton: "Criar conta",
                        width: double.infinity,
                        height: 50,
                        onPressed: onPressedRegister,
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
                  "Já tem uma conta?",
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
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Entrar",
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
