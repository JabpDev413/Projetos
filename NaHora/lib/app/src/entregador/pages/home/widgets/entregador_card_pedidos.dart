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
                Text(
                  "pedido.pedidoNumero.toString()",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "valor entrega",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 14,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              " pedido.nomeCliente ?? "
              "",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            Text(
              "endereço",
              style: context.cusotomFontes.textItalic.copyWith(
                fontSize: 12,
                color: ColorsConstants.primaryColor.withOpacity(0.4),
              ),
            ),
            Text(
              "total itens",
              style: context.cusotomFontes.textItalic.copyWith(
                fontSize: 12,
                color: ColorsConstants.primaryColor.withOpacity(0.4),
              ),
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
}
