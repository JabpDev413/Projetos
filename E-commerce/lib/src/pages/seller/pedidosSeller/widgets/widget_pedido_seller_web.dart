// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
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
  const WidgetPedidoSellerWeb({
    super.key,
    required this.selectedFiltro,
    this.onTapTodos,
    this.onTapPendentes,
    this.onTapEnviados,
    this.onTapEntregues,
    this.onTapCancelado,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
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
            WidgetCardComponent(width: 700, color: CustomColors.actionsColor),
          ],
        ),
      ),
    );
  }
}
