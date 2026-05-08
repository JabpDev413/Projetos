// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/components/widget_card_component.dart';
import 'package:ecommerce/src/widgets/widget_selected_componente.dart';
import 'package:flutter/material.dart';

class WidgetPedidoSellerWeb extends StatelessWidget {
  final int selectedFiltro;
  final Function()? onTapTodos;
  final Function()? onTapPendentes;
  final Function()? onTapEnviados;
  final Function()? onTapEntregues;
  final Function()? onTapCancelado;
  final List<SellerPedidosResponse> pedidosList;
  const WidgetPedidoSellerWeb({
    super.key,
    required this.selectedFiltro,
    this.onTapTodos,
    this.onTapPendentes,
    this.onTapEnviados,
    this.onTapEntregues,
    this.onTapCancelado,
    required this.pedidosList,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 690,

              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    child: WidgetSelectedComponente(
                      onTap: onTapTodos,
                      selectedFiltro: selectedFiltro,
                      titleFiltro: "Todos",
                      value: 1,
                      padding: EdgeInsets.only(left: 15, right: 15),
                    ),
                  ),
                  const SizedBox(width: 5),
                  WidgetSelectedComponente(
                    onTap: onTapPendentes,
                    selectedFiltro: selectedFiltro,
                    titleFiltro: "Pendentes",
                    value: 2,
                    padding: EdgeInsets.only(left: 15, right: 15),
                  ),
                  const SizedBox(width: 5),
                  WidgetSelectedComponente(
                    onTap: onTapEnviados,
                    selectedFiltro: selectedFiltro,
                    titleFiltro: "Enviados",
                    value: 3,
                    padding: EdgeInsets.only(left: 15, right: 15),
                  ),
                  const SizedBox(width: 5),
                  WidgetSelectedComponente(
                    onTap: onTapEntregues,
                    selectedFiltro: selectedFiltro,
                    titleFiltro: "Entregues",
                    value: 4,
                    padding: EdgeInsets.only(left: 15, right: 15),
                  ),
                  const SizedBox(width: 5),
                  WidgetSelectedComponente(
                    onTap: onTapCancelado,
                    selectedFiltro: selectedFiltro,
                    titleFiltro: "Cancelados",
                    value: 5,
                    padding: EdgeInsets.only(left: 15, right: 15),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              "Pedidos",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: ThemeSistema().temaSistema(context)
                    ? CustomColors.screenColor
                    : CustomColors.primaryColor,
              ),
            ),
            const SizedBox(height: 14),
            pedidosList.isNotEmpty
                ? WidgetCardComponent(
                    width: 700,
                    // color: CustomColors.actionsColor,
                    pedidosList: pedidosList,
                  )
                : Center(
                    child: Column(
                      children: [
                        Text(
                          "Sem pedidos",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.inventory_2_outlined, size: 40),
                      ],
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
