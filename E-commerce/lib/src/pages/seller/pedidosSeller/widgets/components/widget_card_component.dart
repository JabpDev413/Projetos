// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_detail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WidgetCardComponent extends StatelessWidget {
  final double? width;
  final double? height;
  // final Color color;
  final List<SellerPedidosResponse> pedidosList;
  const WidgetCardComponent({
    super.key,
    this.width,
    this.height,
    // required this.color,
    required this.pedidosList,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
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
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              // border: Border(
              //   bottom: BorderSide(color: Colors.grey.withOpacity(0.1)),
              // ),
            ),
            child: ListView.builder(
              shrinkWrap:
                  true, // Importante para usar dentro de outra Column/Container
              physics:
                  const NeverScrollableScrollPhysics(), // Evita conflito de scroll
              itemCount: pedidosList.length,
              itemBuilder: (context, index) {
                SellerPedidosResponse ordem = pedidosList[index];
                return InkWell(
                  onTap: () {
                    navegarPageDetail(context, ordem);
                  },
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "#${ordem.orderNumber}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ordem.status == "PENDENTE"
                                            ? Colors.grey.withOpacity(0.1)
                                            : ordem.status == "COMPLETADO"
                                            ? Colors.green.withOpacity(0.1)
                                            : ordem.status == "CANCELADO"
                                            ? Colors.red.withOpacity(0.1)
                                            : Colors.purpleAccent.withOpacity(
                                                0.1,
                                              ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        ordem.status,
                                        style: TextStyle(
                                          color: ordem.status == "PENDENTE"
                                              ? Colors.grey
                                              : ordem.status == "COMPLETADO"
                                              ? Colors.green
                                              : ordem.status == "CANCELADO"
                                              ? Colors.red
                                              : Colors.purpleAccent,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      ordem.customerName,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    Text(
                                      ordem.data,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "R\$ ${ordem.valueTotal.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: !ThemeSistema().temaSistema(context)
                                ? CustomColors.black.withOpacity(0.5)
                                : CustomColors.backgroundColor.withOpacity(0.5),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Divider(
                          color: Colors.grey.withOpacity(0.2),
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void navegarPageDetail(
    BuildContext context,
    final SellerPedidosResponse ordem,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<PedidosSellerController>(context, listen: false),
          child: PedidosSellerDetail(ordem: ordem),
        ),
      ),
    );
  }
}
