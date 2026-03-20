// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';

class AdmPedidosCard extends StatelessWidget {
  final ButtonStyle? styleButton;
  final bool? isVisible;
  final Function()? onPressedCancelar;
  final Function()? onPressed;
  final String? titleButton;
  final IconData? iconButton;
  final bool motorista;
  final AdmPedidos pedido;
  final String status;
  final bool estaDestacado;
  const AdmPedidosCard({
    super.key,
    this.styleButton,
    this.isVisible,
    this.onPressedCancelar,
    this.onPressed,
    this.titleButton,
    this.iconButton,
    required this.motorista,
    required this.pedido,
    required this.status,
    required this.estaDestacado,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: estaDestacado
              ? ColorsConstants.cardColor
              : ColorsConstants.black,
          width: 5,
        ),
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
                  pedido.pedidoNumero.toString(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_outlined,
                      color: ColorsConstants.primaryColor.withOpacity(0.4),
                      size: 18,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      // status == "Pendente"
                      //     ? "${pedido.dataCriacao!.hour.toString().padLeft(2, '0')}:${pedido.dataCriacao!.minute.toString().padLeft(2, '0')}"
                      //     : status == "Preparo" || status == "Pronto"
                      //     ? "${pedido.dataCofirmacao!.hour.toString().padLeft(2, '0')}:${pedido.dataCofirmacao!.minute.toString().padLeft(2, '0')}"
                      //     : pedido.dataSaida != null
                      //     ? "${pedido.dataSaida!.hour.toString().padLeft(2, '0')}:${pedido.dataSaida!.minute.toString().padLeft(2, '0')}"
                      //     : "Ainda não saiu para entrega",
                      _formatarHorario(status, pedido),
                      style: context.cusotomFontes.textItalic.copyWith(
                        fontSize: 14,
                        color: ColorsConstants.primaryColor.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              pedido.nomeCliente ?? "",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  pedido.produtos!.map((e) => "- ${e.produtoNome}").join("\n"),
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 12,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
                Text(
                  "R\$ ${pedido.produtos!.map((e) => "${e.preco}").join("\n")}",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 12,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
            const Divider(),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Taxa entrega",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 12,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
                Text(
                  "R\$ ${pedido.textEntrega ?? 0}",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 12,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 13,
                    color: const Color.fromARGB(
                      255,
                      31,
                      48,
                      74,
                    ).withOpacity(0.4),
                  ),
                ),
                Text(
                  "R\$ ${pedido.total?.toStringAsFixed(2)}",
                  style: TextStyle(
                    color: ColorsConstants.laranja,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 15,
                  color: ColorsConstants.primaryColor.withOpacity(0.4),
                ),
                Text(
                  pedido.endereco ?? "Retirarda na loja",
                  style: context.cusotomFontes.textItalic.copyWith(
                    fontSize: 12,
                    color: ColorsConstants.primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),
            Visibility(visible: motorista, child: const SizedBox(height: 14)),
            Visibility(
              visible: motorista,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.delivery_dining_outlined,
                    size: 20,
                    color: ColorsConstants.appBarColor,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    "Aguardando motorista",
                    style: context.cusotomFontes.textBold.copyWith(
                      fontSize: 14,
                      color: ColorsConstants.appBarColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: styleButton,
                    onPressed: onPressed,

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          iconButton,
                          size: 20,
                          color: ColorsConstants.primaryColor,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          titleButton ?? "",
                          style: TextStyle(color: ColorsConstants.primaryColor),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Visibility(
                  visible: isVisible ?? true,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: ColorsConstants.appBarMeatColor,
                    ),
                    child: IconButton(
                      onPressed: onPressedCancelar,
                      icon: const Icon(
                        Icons.close,
                        color: ColorsConstants.primaryColor,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatarHorario(String? status, dynamic pedido) {
    DateTime? data;
    if (status == "Pendente") {
      data = pedido.dataCriacao;
    } else if (status == "Preparo" || status == "Pronto") {
      data = pedido.dataCofirmacao;
    } else {
      data = pedido.dataSaida;
    }

    // Se a data que escolhemos acima for nula, retornamos o texto de aviso
    if (data == null) {
      return status == "Caminho"
          ? "Ainda não saiu para entrega"
          : "Horário não registrado";
    }

    // Se não for nula, formatamos com segurança
    final hora = data.hour.toString().padLeft(2, '0');
    final minuto = data.minute.toString().padLeft(2, '0');

    return "$hora:$minuto";
  }
}
