import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/material.dart';

class CustomCadastroUserSeletor extends StatelessWidget {
  final bool isCliente;
  final void Function()? onTapCliente;
  final void Function()? onTapVendedor;
  const CustomCadastroUserSeletor({
    super.key,
    required this.isCliente,
    this.onTapCliente,
    this.onTapVendedor,
  });

  @override
  Widget build(BuildContext context) {
    double larguraTela = MediaQuery.of(context).size.width;
    larguraTela = larguraTela > 600 ? 400 : larguraTela * 0.6;
    return Container(
      width: larguraTela,
      height: larguraTela * 0.12,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: !ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundColor
            : CustomColors.backgroundWidgetColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: InkWell(
              onTap: onTapCliente,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: (larguraTela / 2) - 30,
                height: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: ThemeSistema().temaSistema(context) && isCliente
                      ? CustomColors.backgroundColor
                      : ThemeSistema().temaSistema(context) && !isCliente
                      ? CustomColors.backgroundWidgetColor
                      : !ThemeSistema().temaSistema(context) && isCliente
                      ? CustomColors.primaryColor
                      : CustomColors.backgroundColor,
                ),

                child: Center(
                  child: Text(
                    "Cliente",
                    style: TextStyle(
                      color: ThemeSistema().temaSistema(context) && isCliente
                          ? CustomColors.primaryColor
                          : ThemeSistema().temaSistema(context) && !isCliente
                          ? CustomColors.backgroundColor
                          : !ThemeSistema().temaSistema(context) && isCliente
                          ? CustomColors.backgroundColor
                          : !ThemeSistema().temaSistema(context) && !isCliente
                          ? CustomColors.primaryColor
                          : CustomColors.backgroundColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: onTapVendedor,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: (larguraTela / 2) - 30,
                height: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  color: ThemeSistema().temaSistema(context) && isCliente
                      ? CustomColors.backgroundWidgetColor
                      : ThemeSistema().temaSistema(context) && !isCliente
                      ? CustomColors.backgroundColor
                      : !ThemeSistema().temaSistema(context) && isCliente
                      ? CustomColors.backgroundColor
                      : !ThemeSistema().temaSistema(context) && !isCliente
                      ? CustomColors.primaryColor
                      : CustomColors.backgroundColor,
                ),
                child: Center(
                  child: Text(
                    "Vendedor",
                    style: TextStyle(
                      color: ThemeSistema().temaSistema(context) && isCliente
                          ? CustomColors.backgroundColor
                          : ThemeSistema().temaSistema(context) && !isCliente
                          ? CustomColors.primaryColor
                          : !ThemeSistema().temaSistema(context) && isCliente
                          ? CustomColors.primaryColor
                          : !ThemeSistema().temaSistema(context) && !isCliente
                          ? CustomColors.backgroundColor
                          : CustomColors.backgroundColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
