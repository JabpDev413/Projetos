// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_controller.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_card.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_pedidos_column.dart';
import 'package:nahora/app/src/provider/web_socket_chanel_provider.dart';
import 'package:provider/provider.dart';

class AdmWeb extends StatelessWidget {
  final List<AdmPedidos>? pedidosPendente;
  final List<AdmPedidos>? pedidosCaminho;
  final List<AdmPedidos>? pedidosPreparo;
  final DashboardController controller;
  final String textBusca;
  const AdmWeb({
    super.key,
    this.pedidosPendente,
    this.pedidosCaminho,
    this.pedidosPreparo,
    required this.controller,
    required this.textBusca,
  });

  @override
  Widget build(BuildContext context) {
    final socketProvider = Provider.of<WebSocketChanelProvider>(
      context,
      listen: false,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //! NOVOS ////////////////////////////////////////////
        Expanded(
          child: AdmPedidosColumn(
            titulo: "Novos Pedidos",
            quantidadePedidos: pedidosPendente!.length.toString(),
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
                itemCount: pedidosPendente!.length,
                itemBuilder: (context, index) {
                  AdmPedidos? pedidosItem = pedidosPendente![index];
                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        ColorsConstants.laranja,
                      ),
                    ),
                    estaDestacado:
                        textBusca.isNotEmpty &&
                        pedidosItem.pedidoNumero.toString().contains(
                          textBusca,
                        ), // !!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                    titleButton: "Aprovar",
                    iconButton: Icons.check,
                    motorista: false,
                    pedido: pedidosItem,
                    status: "Pendente",
                    onPressed: () async {
                      await controller.aceitar(pedidosItem.pedidoId ?? 0);
                      // Future.delayed(
                      //   Duration(seconds: 1),
                      //   () async =>
                      // );
                      await socketProvider.sendNotificacao(
                        "Seu pedido foi aprovado",
                        pedidosItem.pedidoId ?? 0,
                        "NOTIFICACAO_CLIENTE",
                      );
                      await controller.listarPedidos();
                    },
                    onPressedCancelar: () async {
                      await controller.cancelar(pedidosItem.pedidoId ?? 0);
                      await socketProvider.sendNotificacao(
                        "Seu pedido foi cancelado",
                        pedidosItem.pedidoId ?? 0,
                        "NOTIFICACAO_CLIENTE",
                      );
                      await controller.listarPedidos();
                    },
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
            quantidadePedidos: pedidosPreparo!.length.toString(),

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
                itemCount: pedidosPreparo!.length,
                itemBuilder: (context, index) {
                  AdmPedidos? pedidosItem = pedidosPreparo![index];

                  final grupoDoPedido = controller.state.pedidos?.firstWhere(
                    (grupo) =>
                        grupo.pedidos?.any(
                          (p) => p.pedidoId == pedidosItem.pedidoId,
                        ) ??
                        false,
                    orElse: () => AdmPedidosModel(status: "Desconhecido"),
                  );

                  final String statusAtual = grupoDoPedido?.status ?? "";

                  Color corBotao = statusAtual == "Pronto"
                      ? Colors.green
                      : Colors.blue;
                  String textoBotao = statusAtual == "Pronto"
                      ? "Saiu para entrega"
                      : "Marcar como pronto";

                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(corBotao),
                    ),
                    estaDestacado:
                        textBusca.isNotEmpty &&
                        pedidosItem.pedidoNumero.toString().contains(
                          textBusca,
                        ), //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                    titleButton:
                        textoBotao, //se o status for pronto muda para "Publicar para entrega",
                    iconButton: statusAtual != "Pronto"
                        ? Icons.restaurant_menu_sharp
                        : Icons
                              .delivery_dining_outlined, // se o status for pronto muda o icone para o camião
                    isVisible: false,
                    motorista: false,
                    pedido: pedidosItem,
                    status: "Preparo",
                    onPressed: () async {
                      if (statusAtual != "Pronto") {
                        await controller.pronto(pedidosItem.pedidoId ?? 0);
                        await socketProvider.sendNotificacao(
                          "Seu pedido já esta pronto",
                          pedidosItem.pedidoId ?? 0,
                          "NOVO_PEDIDO",
                        );
                      } else {
                        await socketProvider.sendNotificacao(
                          "Aguardando motorista",
                          pedidosItem.pedidoId ?? 0,
                          "NOTIFICACAO_CLIENTE",
                        );
                        await controller.entrega(pedidosItem.pedidoId ?? 0);
                      }

                      await controller.listarPedidos();
                    },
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
            quantidadePedidos: pedidosCaminho!.length.toString(),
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
                itemCount: pedidosCaminho!.length,
                itemBuilder: (context, index) {
                  AdmPedidos? pedidosItem = pedidosCaminho![index];
                  return AdmPedidosCard(
                    styleButton: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        ColorsConstants.appBarColor,
                      ),
                    ),
                    estaDestacado:
                        textBusca.isNotEmpty &&
                        pedidosItem.pedidoNumero.toString().contains(
                          textBusca,
                        ), //!!!!!!!!!!!!!!!!!!!!!!!!!!!!
                    titleButton:
                        "Finalizar Entrega", //se o status for pronto muda para "Publicar para entrega",
                    iconButton: Icons
                        .check, // se o status for pronto muda o icone para o camião
                    isVisible: false,
                    motorista: true,
                    pedido: pedidosItem,
                    status: "Caminho",
                    onPressed: () async {
                      await controller.finalizar(pedidosItem.pedidoId ?? 0);

                      await controller.listarPedidos();

                      await socketProvider.sendNotificacao(
                        "Pedido finalizado",
                        pedidosItem.pedidoId ?? 0,
                        "FINALIZADO",
                      );
                    },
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
