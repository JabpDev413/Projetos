// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/material.dart';

class WidgetSelectedComponente extends StatelessWidget {
  final int selectedFiltro;
  final Function()? onTap;
  final String titleFiltro;
  final int value;
  final EdgeInsetsGeometry padding;
  const WidgetSelectedComponente({
    super.key,
    required this.selectedFiltro,
    this.onTap,
    required this.titleFiltro,
    required this.value,
    required this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: ThemeSistema().temaSistema(context)
                ? CustomColors.backgroundColor.withOpacity(0.4)
                : CustomColors.backgroundWidgetColor.withOpacity(0.2),
          ),
          color: selectedFiltro == value && ThemeSistema().temaSistema(context)
              ? CustomColors.backgroundColor
              : selectedFiltro == value && !ThemeSistema().temaSistema(context)
              ? CustomColors.primaryColor
              : selectedFiltro != value && !ThemeSistema().temaSistema(context)
              ? CustomColors.backgroundColor
              : CustomColors.primaryColor,
        ),
        padding: padding,
        child: Padding(
          padding: const EdgeInsets.only(
            left: 10,
            top: 5,
            bottom: 5,
            right: 10,
          ),
          child: Text(
            titleFiltro,
            style: TextStyle(
              color:
                  selectedFiltro == value && ThemeSistema().temaSistema(context)
                  ? CustomColors.primaryColor
                  : selectedFiltro == value &&
                        !ThemeSistema().temaSistema(context)
                  ? CustomColors.screenColor
                  : selectedFiltro != value &&
                        !ThemeSistema().temaSistema(context)
                  ? CustomColors.primaryColor
                  : CustomColors.screenColor,
              fontWeight: selectedFiltro == value
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
