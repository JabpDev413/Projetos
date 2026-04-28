// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/material.dart';

class BuildContentItemPayment extends StatelessWidget {
  final void Function(int?, bool)? onChangedPix;
  final bool isPix;
  final void Function(int?, bool)? onChangedCC;
  final bool isCC;
  final void Function(int?, bool)? onChangedBL;
  final bool isBL;

  const BuildContentItemPayment({
    super.key,
    this.onChangedPix,
    required this.isPix,
    this.onChangedCC,
    required this.isCC,
    this.onChangedBL,
    required this.isBL,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor.withOpacity(0.6)
                          : CustomColors.backgroundWidgetColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.pix_outlined,
                      color: CustomColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "PIX",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black
                              : CustomColors.backgroundColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Pagamento rápido e seguro",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black.withOpacity(0.6)
                              : CustomColors.backgroundColor.withOpacity(0.6),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Transform.scale(
                scale: 0.6,
                child: Switch(
                  // activeColor: ColorsConstants.laranja,
                  activeColor: CustomColors.backgroundColor,
                  activeTrackColor: Colors.green,
                  value: isPix,
                  onChanged: (value) {
                    onChangedPix?.call(1, isPix);
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor.withOpacity(0.6)
                          : CustomColors.backgroundWidgetColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.credit_card_outlined,
                      color: CustomColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CC",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black
                              : CustomColors.backgroundColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Cartão de Credito",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black.withOpacity(0.6)
                              : CustomColors.backgroundColor.withOpacity(0.6),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Transform.scale(
                scale: 0.6,
                child: Switch(
                  // activeColor: ColorsConstants.laranja,
                  activeColor: CustomColors.backgroundColor,
                  activeTrackColor: Colors.green,
                  value: isCC,
                  onChanged: (value) {
                    onChangedCC?.call(2, isCC);
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor.withOpacity(0.6)
                          : CustomColors.backgroundWidgetColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.receipt_long,
                      color: CustomColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "BL",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black
                              : CustomColors.backgroundColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Boleto bancario",
                        style: TextStyle(
                          color: !ThemeSistema().temaSistema(context)
                              ? CustomColors.black.withOpacity(0.6)
                              : CustomColors.backgroundColor.withOpacity(0.6),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Transform.scale(
                scale: 0.6,
                child: Switch(
                  // activeColor: ColorsConstants.laranja,
                  activeColor: CustomColors.backgroundColor,
                  activeTrackColor: Colors.green,
                  value: isBL,
                  onChanged: (value) {
                    onChangedBL?.call(3, isBL);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
