// ignore_for_file: non_constant_identifier_names, deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class WidgetCardDetail extends StatelessWidget {
  final List<Widget> children;
  const WidgetCardDetail({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: kIsWeb ? 600 : context.percentWidth(0.9),
      // height: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
            : CustomColors.backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

Widget WidgetItemDetail(
  BuildContext context,
  Widget? Iconchild,
  String titleItem,
  subTitleItem,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey.withOpacity(0.4),
            child: Iconchild,
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titleItem,
                style: TextStyle(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Text(
                subTitleItem,
                style: TextStyle(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
