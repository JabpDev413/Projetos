// ignore_for_file: deprecated_member_use

import 'dart:typed_data';

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomComponents extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  const CustomComponents({super.key, this.child, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: !ThemeSistema().temaSistema(context)
                ? CustomColors.backgroundColor
                : CustomColors.backgroundWidgetColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: CustomColors.black.withOpacity(0.2),
              width: 1,
            ),
            // shape: BoxShape.circle,
          ),
          child: child,
        ),
      ],
    );
  }
}

Widget buildContentCabecalho(
  BuildContext context,
  Function()? onTapImage,
  Uint8List? fotoSelecionada,
  String fotoAtual,
) {
  return Row(
    children: [
      const SizedBox(width: 20),
      Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: CustomColors.backgroundColor,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            CircleAvatar(
              backgroundColor: CustomColors.backgroundWidgetColor.withOpacity(
                0.2,
              ),
              maxRadius: 50,
              backgroundImage: fotoSelecionada != null
                  ? MemoryImage(fotoSelecionada)
                  : NetworkImage(
                      "http://172.16.251.22:9090/api/uploads/$fotoAtual",
                    ),
              child: fotoSelecionada == null && fotoAtual == ""
                  ? Icon(
                      Icons.person_outlined,
                      size: 50,
                      color: CustomColors.black,
                    )
                  : null,
            ),
            Positioned(
              right: -1,
              bottom: -1,
              child: InkWell(
                onTap: onTapImage,
                child: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: CustomColors.backgroundWidgetColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    color: CustomColors.screenColor,
                    size: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(width: 20),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Provider.of<AuthProvider>(context).usuario!.nameStore,
              style: TextStyle(
                color: !ThemeSistema().temaSistema(context)
                    ? CustomColors.black.withOpacity(0.8)
                    : CustomColors.backgroundColor.withOpacity(0.8),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              Provider.of<AuthProvider>(context).usuario!.email,
              style: TextStyle(
                color: !ThemeSistema().temaSistema(context)
                    ? CustomColors.black.withOpacity(0.8)
                    : CustomColors.backgroundColor.withOpacity(0.8),
                fontSize: 14,
                fontWeight: FontWeight.w300,
              ),
            ),
            // const SizedBox(height: 5),
            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.green.withOpacity(0.25),
            //     borderRadius: BorderRadius.circular(16),
            //   ),
            //   child: const Padding(
            //     padding: EdgeInsets.symmetric(
            //       horizontal: 14.0,
            //       vertical: 2.0,
            //     ),
            //     child: Text(
            //       'Verificada',
            //       style: TextStyle(
            //         color: Colors.green,
            //         fontSize: 12,
            //         fontWeight: FontWeight.bold,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    ],
  );
}

Widget buildContentHeaders(BuildContext context, List<Widget> child) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: child,
    ),
  );
}

Widget buildContentItem(
  BuildContext context,
  IconData icon,
  String title,
  String subTitle,
  Widget? iconWidget,
  void Function(String?)? onTapItem,
) {
  return InkWell(
    onTap: () => onTapItem?.call(subTitle),
    child: Padding(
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
                child: Icon(icon, color: CustomColors.primaryColor),
              ),
              const SizedBox(width: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: !ThemeSistema().temaSistema(context)
                          ? CustomColors.black
                          : CustomColors.backgroundColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subTitle,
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
          iconWidget ??
              Icon(
                Icons.arrow_forward_ios,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.screenColor
                    : CustomColors.backgroundWidgetColor,
                size: 15,
              ),
        ],
      ),
    ),
  );
}
