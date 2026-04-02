// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/pages/recuperarSenha/widgets/widget_text_field_codigo.dart';
import 'package:ecommerce/src/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class WidgetRecuperarSenhaAndroid extends StatelessWidget {
  final Function()? onPressedEnviarEmail;
  final bool isSuccess;
  final TextEditingController emailController;
  final TextEditingController code1Controller;
  final TextEditingController code2Controller;
  final TextEditingController code3Controller;
  final TextEditingController code4Controller;
  final FocusNode code1Focus;
  final FocusNode code2Focus;
  final FocusNode code3Focus;
  final FocusNode code4Focus;
  const WidgetRecuperarSenhaAndroid({
    super.key,
    this.onPressedEnviarEmail,
    required this.isSuccess,
    required this.emailController,
    required this.code1Controller,
    required this.code2Controller,
    required this.code3Controller,
    required this.code4Controller,
    required this.code1Focus,
    required this.code2Focus,
    required this.code3Focus,
    required this.code4Focus,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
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
                "Esqueceu sua senha?",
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
                  "Digite seu e-mail para receber o código de recuperação de senha",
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
                  child: !isSuccess
                      ? Column(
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
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                  fontSize: 14,
                                ),
                                counterText: "",
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  size: 18,
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.screenColor
                                      : CustomColors.primaryColor.withOpacity(
                                          0.7,
                                        ),
                                ),
                              ),
                              cursorHeight: 20,
                              controller: emailController,
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.emailAddress,
                            ),

                            const SizedBox(height: 24),
                            CustomElevatedButton(
                              titleButton: "Enviar e-mail",
                              width: double.infinity,
                              height: 50,
                              onPressed: onPressedEnviarEmail,
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "E-mail enviado com sucesso!",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: ThemeSistema().temaSistema(context)
                                    ? CustomColors.backgroundColor
                                    : CustomColors.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                WidgetTextFieldCodigo(
                                  codeController: code1Controller,
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      code2Focus.requestFocus();
                                    }
                                  },
                                  codeFocus: code1Focus,
                                ),
                                WidgetTextFieldCodigo(
                                  codeController: code2Controller,
                                  codeFocus: code2Focus,
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      code3Focus.requestFocus();
                                    }
                                  },
                                ),

                                WidgetTextFieldCodigo(
                                  codeController: code3Controller,
                                  codeFocus: code3Focus,
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      code4Focus.requestFocus();
                                    }
                                  },
                                ),

                                WidgetTextFieldCodigo(
                                  codeController: code4Controller,
                                  codeFocus: code4Focus,
                                  onChanged: (value) {
                                    if (value.length == 1) {
                                      code4Focus.unfocus();
                                    }
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),
                            CustomElevatedButton(
                              titleButton: "Verificar código",
                              width: double.infinity,
                              height: 50,
                              onPressed: onPressedEnviarEmail,
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
