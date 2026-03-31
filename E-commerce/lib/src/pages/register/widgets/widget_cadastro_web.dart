// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/widgets/custom_cadastro_user_seletor.dart';
import 'package:ecommerce/src/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class WidgetCadastroWeb extends StatelessWidget {
  final bool isCliente;
  final void Function()? onTapCliente;
  final void Function()? onTapVendedor;
  final GlobalKey<FormState> formKey;
  const WidgetCadastroWeb({
    super.key,
    required this.isCliente,
    this.onTapCliente,
    this.onTapVendedor,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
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
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Nome completo",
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
                        hintText: "Digite nome completo",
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
                        suffixIcon: Icon(
                          Icons.visibility_off_outlined,
                          size: 18,
                          color: ThemeSistema().temaSistema(context)
                              ? CustomColors.screenColor
                              : CustomColors.primaryColor.withOpacity(0.7),
                        ),
                      ),

                      cursorHeight: 20,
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
                              hintText: "000.000.000-00",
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
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomElevatedButton(
                      titleButton: "Criar conta",
                      width: double.infinity,
                      height: 50,
                      onPressed: () {
                        // Lógica de login aqui
                      },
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
    );
  }
}
