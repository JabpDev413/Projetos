// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';

class CustomCardItem extends StatelessWidget {
  final Function()? onPressedFavorito;
  final Function()? onPressedAcompanharPedido;
  final bool? favorite;
  final String? nomeProduto;
  final String? preco;
  final String? numeroPedido;
  final String? tempoEstimado;
  final String? status;
  final String? descricao;
  final String? horaEntrega;
  final String? titleButtom;
  const CustomCardItem({
    super.key,
    this.onPressedFavorito,
    this.favorite,
    this.nomeProduto,
    this.preco,
    this.numeroPedido,
    this.tempoEstimado,
    this.status,
    this.descricao,
    this.horaEntrega,
    this.onPressedAcompanharPedido,
    this.titleButtom,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: context.percentWidth(0.9),
          decoration: BoxDecoration(
            border: Border.all(
              color: ThemeSistema().temaSistema(context)
                  ? ColorsConstants.primaryColor
                  : ColorsConstants.letrasColor,
            ),
            borderRadius: BorderRadius.circular(12),
            color: ThemeSistema().temaSistema(context)
                ? ColorsConstants.letrasColor
                : ColorsConstants.primaryColor,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      nomeProduto ?? "",
                      style: context.cusotomFontes.textBold.copyWith(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor
                            : ColorsConstants.letrasColor,
                      ),
                    ),
                    Text(
                      preco ?? "",
                      style: context.cusotomFontes.textExtraBold.copyWith(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor
                            : ColorsConstants.letrasColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          numeroPedido.toString(),
                          style: context.cusotomFontes.textRegular.copyWith(
                            color: ThemeSistema().temaSistema(context)
                                ? ColorsConstants.primaryColor
                                : ColorsConstants.letrasColor,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          status != "Finalizado" && status != "Cancelado"
                              ? horaEntrega.toString()
                              : "",
                          style: context.cusotomFontes.textRegular.copyWith(
                            color: ThemeSistema().temaSistema(context)
                                ? ColorsConstants.primaryColor
                                : ColorsConstants.letrasColor,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      status != "Finalizado" && status != "Cancelado"
                          ? tempoEstimado.toString()
                          : "",
                      style: context.cusotomFontes.textRegular.copyWith(
                        color: ColorsConstants.appBarMeatColor,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 25,
                      // width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: status == "Pendente"
                            ? ColorsConstants.cardColor.withOpacity(0.1)
                            : status == "Preparo"
                            ? ColorsConstants.buttonColor.withOpacity(0.1)
                            : status == "Caminho"
                            ? ColorsConstants.promocoesColor.withOpacity(0.1)
                            : status == "Finalizado"
                            ? ColorsConstants.appBarVeganColor.withOpacity(0.1)
                            : status == "Cancelado"
                            ? ColorsConstants.appBarMeatColor.withOpacity(0.1)
                            : null,
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 5),
                          Icon(
                            status == "Pendente"
                                ? Icons.hourglass_bottom_sharp
                                : status == "Preparo"
                                ? Icons.timer_sharp
                                : status == "Caminho"
                                ? Icons.location_on
                                : status == "Finalizado"
                                ? Icons.inventory_2_outlined
                                : status == "Cancelado"
                                ? Icons.local_shipping_rounded
                                : null,
                            size: 20,
                            color: status == "Pendente"
                                ? ColorsConstants.cardColor
                                : status == "Preparo"
                                ? ColorsConstants.buttonColor
                                : status == "Caminho"
                                ? ColorsConstants.promocoesColor
                                : status == "Finalizado"
                                ? ColorsConstants.appBarVeganColor
                                : status == "Cancelado"
                                ? ColorsConstants.appBarMeatColor
                                : null,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            status == "Pendente"
                                ? "Pendente de aprovação"
                                : status == "Preparo"
                                ? "Em preparo"
                                : status == "Caminho"
                                ? "A caminho"
                                : status == "Finalizado"
                                ? "Entregue"
                                : status == "Cancelado"
                                ? "Cancelado"
                                : "",
                            style: context.cusotomFontes.textRegular.copyWith(
                              color: status == "Pendente"
                                  ? ColorsConstants.cardColor
                                  : status == "Preparo"
                                  ? ColorsConstants.buttonColor
                                  : status == "Caminho"
                                  ? ColorsConstants.promocoesColor
                                  : status == "Finalizado"
                                  ? ColorsConstants.appBarVeganColor
                                  : status == "Cancelado"
                                  ? ColorsConstants.appBarMeatColor
                                  : null,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onPressedFavorito,
                      icon: Icon(
                        !favorite!
                            ? Icons.favorite_border
                            : Icons.favorite_rounded,
                        size: 30,
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor
                            : ColorsConstants.letrasColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Divider(
                  color: ThemeSistema().temaSistema(context)
                      ? ColorsConstants.primaryColor
                      : ColorsConstants.letrasColor,
                  // height: 1,
                ),
                const SizedBox(height: 15),
                Text(
                  descricao ?? "",
                  style: context.cusotomFontes.textItalic.copyWith(
                    color: ThemeSistema().temaSistema(context)
                        ? ColorsConstants.primaryColor
                        : ColorsConstants.letrasColor,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 15),
                Visibility(
                  visible: status != "Finalizado" && status != "Cancelado",
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                        ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor.withOpacity(0.3)
                            : ColorsConstants.letrasColor.withOpacity(0.3),
                      ),
                    ),
                    onPressed: onPressedAcompanharPedido,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          titleButtom ?? "",
                          style: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? ColorsConstants.primaryColor
                                : ColorsConstants.letrasColor,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: ThemeSistema().temaSistema(context)
                              ? ColorsConstants.primaryColor
                              : ColorsConstants.letrasColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
