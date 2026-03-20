// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';

class EntregadorCardPedidos extends StatelessWidget {
  final ButtonStyle? styleButton;
  final Function()? onPressed;
  final EntregadorPedidoResponse pedido;
  const EntregadorCardPedidos({
    super.key,
    this.styleButton,
    this.onPressed,
    required this.pedido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: ColorsConstants.black, width: 5),
      ),
      margin: const EdgeInsets.only(bottom: 16),
      color: ColorsConstants.black,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      numeroMascarado(pedido.codigo),
                      style: context.cusotomFontes.textExtraBold.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: ColorsConstants.appBarVeganColor.withOpacity(
                          0.1,
                        ),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          pedido.status ?? "",
                          style: context.cusotomFontes.textRegular.copyWith(
                            color: ColorsConstants.appBarVeganColor.withOpacity(
                              0.8,
                            ),
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 5),
                Text(
                  "R\$ ${pedido.valor?.toStringAsFixed(2)}",
                  style: context.cusotomFontes.textExtraBold.copyWith(
                    fontSize: 14,
                    color: ColorsConstants.laranja.withOpacity(0.4),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              pedido.cliente ?? "",
              style: context.cusotomFontes.textExtraBold.copyWith(fontSize: 14),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: ColorsConstants.primaryColor.withOpacity(0.4),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  "endereço",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 14,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  color: ColorsConstants.primaryColor.withOpacity(0.4),
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  pedido.quantidadeItens != 1
                      ? "${pedido.quantidadeItens} Itens"
                      : "${pedido.quantidadeItens} Item",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 14,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            ElevatedButton(
              style: styleButton,
              onPressed: onPressed,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.delivery_dining_outlined,
                    size: 20,
                    color: ColorsConstants.primaryColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "Aceitar Entrega",
                    style: TextStyle(color: ColorsConstants.primaryColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String numeroMascarado(int? pedidoNumero) {
    if (pedidoNumero == null) return "";

    final numeroStr = pedidoNumero.toString();

    // Se tiver apenas 1 dígito, não tem o que mascarar
    if (numeroStr.length <= 1) return numeroStr;

    // Pega apenas o primeiro caractere
    final primeiro = numeroStr.substring(0, 1);

    // Cria uma sequência de '*' com o tamanho do restante da string
    final restoMascarado = '*' * (numeroStr.length - 1);

    return '$primeiro$restoMascarado';
  }
}
