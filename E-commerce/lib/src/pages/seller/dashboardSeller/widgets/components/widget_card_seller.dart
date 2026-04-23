// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/material.dart';

class WidgetCardSeller extends StatelessWidget {
  final Widget? childIcone;
  final String title;
  final String subTitle;
  final double? width;
  const WidgetCardSeller({
    super.key,
    this.childIcone,
    required this.title,
    required this.subTitle,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 400,
      alignment: Alignment.topLeft,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: ThemeSistema().temaSistema(context)
              ? CustomColors.backgroundColor.withOpacity(0.4)
              : CustomColors.backgroundWidgetColor.withOpacity(0.2),
        ),
        color: ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
            : CustomColors.backgroundColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ThemeSistema().temaSistema(context)
                  ? CustomColors.backgroundColor
                  : CustomColors.backgroundWidgetColor.withOpacity(0.2),
            ),

            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: childIcone,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          Text(
            subTitle,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
          ),
        ],
      ),
    );
  }
}
