// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_card.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_column.dart';

class AdmMobile extends StatelessWidget {
  final AdmPedidos pedidos;
  const AdmMobile({super.key, required this.pedidos});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AdmPedidosColumn(
          titulo: "Novos Pedidos",
          quantidadePedidos: "1",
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
              itemCount: 3,
              itemBuilder: (context, index) {
                return AdmPedidosCard(
                  styleButton: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      ColorsConstants.laranja,
                    ),
                  ),
                  estaDestacado: false,
                  titleButton: "Aprovar",
                  iconButton: Icons.check,
                  motorista: false,
                  pedido: AdmPedidos(),
                  status: "",
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 30),
        AdmPedidosColumn(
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
                  estaDestacado: false,
                  titleButton:
                      "Marcar como pronto", //se o status for pronto muda para "Publicar para entrega",
                  iconButton: Icons
                      .restaurant_menu_sharp, // se o status for pronto muda o icone para o camião
                  isVisible: false,
                  motorista: false,
                  pedido: AdmPedidos(),
                  status: "",
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 30),
        AdmPedidosColumn(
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
                  estaDestacado: false,
                  titleButton:
                      "Finalizar Entrega", //se o status for pronto muda para "Publicar para entrega",
                  iconButton: Icons
                      .check, // se o status for pronto muda o icone para o camião
                  isVisible: false,
                  motorista: true,
                  pedido: AdmPedidos(),
                  status: "",
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
