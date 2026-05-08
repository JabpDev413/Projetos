// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/env/env.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:flutter/material.dart';

class ComponentsCardProduto extends StatelessWidget {
  final bool _isHovered;
  final void Function(int)? onEnter;
  final void Function()? onExit;
  final CustomerDashboardResponse products;
  final bool isWeb;
  const ComponentsCardProduto({
    super.key,
    required bool isHovered,
    this.onEnter,
    this.onExit,
    required this.products,
    required this.isWeb,
  }) : _isHovered = isHovered;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onEnter?.call(products.id),
      onExit: (_) => onExit?.call(),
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
                        height: 280,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Badge de desconto (opcional)
                    Visibility(
                      visible: products
                          .promocao, //todos ------------------------------------------------> se tiver promoção
                      child: Positioned(
                        top: 15,
                        left: 15,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: CustomColors.actionsColor,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            "- ${calcularDesconto(products.preco, products.precoPromocao)}%",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: CustomColors.black,
                            ),
                          ),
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
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          products.name,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          products.storeName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 10),
                        !products.promocao
                            ? Text(
                                "R\$ ${products.preco}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              )
                            : Row(
                                children: [
                                  Text(
                                    "R\$ ${products.preco}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 14,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "R\$ ${products.precoPromocao}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                      ],
                    ),
                  ),

                  // Botão de "+" que aparece no Hover
                  isWeb
                      ? Positioned(
                          right: 0,
                          bottom: 0,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: _isHovered
                                ? 1.0
                                : 0.0, // Aparece/Desaparece
                            child: SizedBox(
                              width: 30,
                              height: 30,
                              child: FloatingActionButton.small(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                onPressed: () {},
                                shape: const CircleBorder(),
                                backgroundColor:
                                    !ThemeSistema().temaSistema(context)
                                    ? CustomColors.backgroundWidgetColor
                                    : CustomColors.screenColor,
                                elevation: 2,
                                child: Icon(
                                  Icons.add,
                                  color: ThemeSistema().temaSistema(context)
                                      ? CustomColors.backgroundWidgetColor
                                      : CustomColors.screenColor,
                                ),
                              ),
                            ),
                          ),
                        )
                      : Positioned(
                          right: 0,
                          bottom: 0,
                          child: SizedBox(
                            width: 25,
                            height: 25,
                            child: FloatingActionButton.small(
                              onPressed: () {},
                              shape: const CircleBorder(),

                              backgroundColor:
                                  !ThemeSistema().temaSistema(context)
                                  ? CustomColors.backgroundWidgetColor
                                  : CustomColors.screenColor,
                              elevation: 2,

                              child: Icon(
                                Icons.add,
                                color: ThemeSistema().temaSistema(context)
                                    ? CustomColors.backgroundWidgetColor
                                    : CustomColors.screenColor,
                                size: 20,
                              ),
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

  String calcularDesconto(double preco, double precoPromocao) {
    if (preco <= 0 || precoPromocao >= preco) {
      return '0'; // Retorna 0 se não houver desconto real ou se o preço for inválido
    }

    double diferenca = preco - precoPromocao;
    double percentual = (diferenca / preco) * 100;

    // Retorna como String sem casas decimais (ex: "17")
    return percentual.toStringAsFixed(0);
  }
}
