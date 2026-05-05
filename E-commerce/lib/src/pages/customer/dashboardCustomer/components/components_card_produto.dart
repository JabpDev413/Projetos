// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/env/env.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ComponentsCardProduto extends StatelessWidget {
  final bool _isHovered;
  final void Function(PointerEnterEvent)? onEnter;
  final void Function(PointerExitEvent)? onExit;
  final CustomerDashboardResponse products;
  const ComponentsCardProduto({
    super.key,
    required bool isHovered,
    this.onEnter,
    this.onExit,
    required this.products,
  }) : _isHovered = isHovered;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: onEnter,
      onExit: onExit,
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 250,

        decoration: BoxDecoration(
          color: ThemeSistema().temaSistema(context)
              ? CustomColors.backgroundWidgetColor.withOpacity(0.3)
              : CustomColors.backgroundColor.withOpacity(0.9),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: !ThemeSistema().temaSistema(context)
                ? CustomColors.backgroundWidgetColor.withOpacity(0.2)
                : CustomColors.backgroundColor.withOpacity(0.2),
            width: 0.5,
          ),
          boxShadow: [
            if (_isHovered)
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: Column(
          children: [
            // Área da Imagem com Zoom
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(25),
                ),
                child: Stack(
                  children: [
                    AnimatedScale(
                      scale: _isHovered
                          ? 1.1
                          : 1.0, // Efeito de crescer a imagem
                      duration: const Duration(milliseconds: 300),
                      child: Image.network(
                        "${Env.env['backend_base_url']}/uploads/${products.image}",
                        height: 250,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Badge de desconto (opcional)
                    Positioned(
                      top: 15,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Text(
                          "-17%",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Área de Informações
            Padding(
              padding: const EdgeInsets.all(15),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "ARKTIS",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const Text(
                        "Cloud Runner Elite",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        r"$189",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),

                  // Botão de "+" que aparece no Hover
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: _isHovered ? 1.0 : 0.0, // Aparece/Desaparece
                      child: FloatingActionButton.small(
                        onPressed: () {},
                        backgroundColor: Colors.white,
                        elevation: 2,
                        child: const Icon(Icons.add, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
