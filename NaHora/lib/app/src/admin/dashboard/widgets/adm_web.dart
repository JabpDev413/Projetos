// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_card.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_column.dart';

class AdmWeb extends StatelessWidget {
  final List<AdmPedidosModel> pedidosPendentes;
  final List<AdmPedidosModel> pedidosPreparo;
  final List<AdmPedidosModel> pedidosCaminho;
  const AdmWeb({
    super.key,
    required this.pedidosPendentes,
    required this.pedidosPreparo,
    required this.pedidosCaminho,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //! NOVOS ////////////////////////////////////////////
        Expanded(
          child: AdmPedidosColumn(
            titulo: "Novos Pedidos",
            quantidadePedidos: pedidosPendentes.length.toString(),
            colorCard: ColorsConstants.buttonColor.withOpacity(0.1),
            childIcone: Icon(
              Icons.receipt_long,
              color: ColorsConstants.primaryColor,
              size: 25,
            ),
            colorIcone: ColorsConstants.buttonColor.withOpacity(0.8),
            widget: SizedBox(
              height: context.percentHeight(0.9),
              child: ListView.builder(
                itemCount: pedidosPendentes.length,
                itemBuilder: (context, index) {
                  AdmPedidosModel pedidosModel = pedidosPendentes[index];
                  List<AdmPedidos>? pedidosList = pedidosModel.pedidos;
                  AdmPedidos pedidos = pedidosList![index];
                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        ColorsConstants.laranja,
                      ),
                    ),
                    titleButton: "Aprovar",
                    iconButton: Icons.check,
                    motorista: false,
                    pedidos: pedidos,
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 24),
        //! PREPARO //////////////////////////////////////////
        Expanded(
          child: AdmPedidosColumn(
            titulo: "Em preparo",
            quantidadePedidos: "1",

            colorCard: Colors.blue.withOpacity(0.1),
            childIcone: Icon(
              Icons.restaurant_menu_outlined,
              color: ColorsConstants.primaryColor,
              size: 25,
            ),
            colorIcone: Colors.blue.withOpacity(0.8),
            widget: SizedBox(
              height: context.percentHeight(0.9),
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(Colors.blue),
                    ),
                    titleButton:
                        "Marcar como pronto", //se o status for pronto muda para "Publicar para entrega",
                    iconButton: Icons
                        .restaurant_menu_sharp, // se o status for pronto muda o icone para o camião
                    isVisible: false,
                    motorista: false,
                    pedidos: AdmPedidos(),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 24),
        //! ENTREGA //////////////////////////////////////////
        Expanded(
          child: AdmPedidosColumn(
            quantidadePedidos: "1",
            titulo: "Saiu para Entrega",

            colorCard: ColorsConstants.appBarColor.withOpacity(0.1),
            childIcone: Icon(
              Icons.delivery_dining_outlined,
              color: ColorsConstants.primaryColor,
              size: 25,
            ),
            colorIcone: ColorsConstants.appBarColor.withOpacity(0.8),
            widget: SizedBox(
              height: context.percentHeight(0.9),
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        ColorsConstants.appBarColor,
                      ),
                    ),
                    titleButton:
                        "Finalizar Entrega", //se o status for pronto muda para "Publicar para entrega",
                    iconButton: Icons
                        .check, // se o status for pronto muda o icone para o camião
                    isVisible: false,
                    motorista: true,
                    pedidos: AdmPedidos(),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
