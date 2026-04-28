// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/components/custom_components.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/components/build_content_item_payment.dart';
import 'package:flutter/material.dart';

class WidgetPaymentSellerMobile extends StatelessWidget {
  final bool isPix;
  final void Function(int?, bool)? onChangedPix;
  final bool isCC;
  final void Function(int?, bool)? onChangedCC;
  final bool isBL;
  final void Function(int?, bool)? onChangedBL;
  const WidgetPaymentSellerMobile({
    super.key,
    required this.isPix,
    this.onChangedPix,
    required this.isCC,
    this.onChangedCC,
    required this.isBL,
    this.onChangedBL,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: CustomComponents(
              width: 600,
              child: buildContentHeaders(context, [
                Text(
                  "Metodos de pagamento",
                  style: TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.black.withOpacity(0.5)
                        : CustomColors.backgroundColor.withOpacity(0.5),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 5),

                BuildContentItemPayment(
                  isPix: isPix,
                  onChangedPix: onChangedPix,
                  isCC: isCC,
                  onChangedCC: onChangedCC,
                  isBL: isBL,
                  onChangedBL: onChangedBL,
                ),
              ]),
            ),
          ),
        ),
      ],
    );
  }
}
