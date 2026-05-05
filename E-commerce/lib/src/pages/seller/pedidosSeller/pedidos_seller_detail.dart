// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_state.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/components/widget_card_detail.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PedidosSellerDetail extends StatefulWidget {
  final SellerPedidosResponse ordem;
  const PedidosSellerDetail({super.key, required this.ordem});

  @override
  State<PedidosSellerDetail> createState() => _PedidosSellerDetailState();
}

class _PedidosSellerDetailState
    extends BaseState<PedidosSellerDetail, PedidosSellerController> {
  late SellerPedidosResponse ordem;

  @override
  void initState() {
    super.initState();
    ordem = widget.ordem;
  }

  double somaTotalItens = 0.0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PedidosSellerController, PedidosSellerState>(
      listener: (context, state) async {
        switch (state.status) {
          case PedidosSellerStatus.loading:
            showLoader();
            break;
          case PedidosSellerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case PedidosSellerStatus.success:
            await controller.findOrdersSeller();

            // log(ordem.toString());
            hideLoader();
            break;
          case PedidosSellerStatus.loaded:
            log(
              "status: ${state.pedidosList.firstWhere((o) => o.id == ordem.id)}",
            );
            setState(() {
              ordem = state.pedidosList.firstWhere((o) => o.id == ordem.id);
            });
            hideLoader();
            break;
          default:
            hideLoader();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Detalhes do pedido',
                          style: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.backgroundColor
                                : CustomColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "#${ordem.orderNumber}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: ordem.status == "PENDENTE"
                            ? Colors.grey.withOpacity(0.4)
                            : ordem.status == "COMPLETADO"
                            ? Colors.green.withOpacity(0.2)
                            : ordem.status == "CANCELADO"
                            ? Colors.red.withOpacity(0.2)
                            : Colors.purpleAccent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        ordem.status,
                        style: TextStyle(
                          color: ordem.status == "PENDENTE"
                              ? Colors.black.withOpacity(0.8)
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
              ),
            ),
            backgroundColor: ThemeSistema().temaSistema(context)
                ? CustomColors.black
                : CustomColors.screenColor,
          ),
          bottomNavigationBar: ordem.status == "PENDENTE"
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: kIsWeb ? 600 : context.percentWidth(0.9),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            padding: !kIsWeb
                                ? MaterialStateProperty.all(
                                    const EdgeInsets.all(20),
                                  )
                                : MaterialStateProperty.all(
                                    const EdgeInsets.all(30),
                                  ),
                          ),
                          onPressed: () async {
                            await controller.sendOrderToUser(
                              ordem.id,
                              ordem.orderNumber,
                            );
                          },

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.ads_click),
                              const SizedBox(width: 15),
                              Text("Marcar como enviado"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : null,
          body: SingleChildScrollView(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetCardDetail(
                      children: [
                        Text(
                          "Cliente",
                          style: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.backgroundColor
                                : CustomColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),
                        WidgetItemDetail(
                          context,
                          Icon(
                            Icons.person_outline_outlined,
                            color: CustomColors.black,
                          ),
                          "Nome",
                          ordem.customerName,
                        ),
                        const SizedBox(height: 14),
                        WidgetItemDetail(
                          context,
                          Icon(
                            Icons.person_outline_outlined,
                            color: CustomColors.black,
                          ),
                          "Endereço",
                          ordem.customerAddress,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    WidgetCardDetail(
                      children: [
                        Text(
                          "Informações",
                          style: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.backgroundColor
                                : CustomColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),
                        WidgetItemDetail(
                          context,
                          Icon(Icons.date_range, color: CustomColors.black),
                          "Data",
                          ordem.data,
                        ),
                        const SizedBox(height: 14),
                        WidgetItemDetail(
                          context,
                          Icon(Icons.payment, color: CustomColors.black),
                          "Pagamento",
                          ordem.paymentMethod,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    WidgetCardDetail(
                      children: [
                        Text(
                          "Itens",
                          style: TextStyle(
                            color: ThemeSistema().temaSistema(context)
                                ? CustomColors.backgroundColor
                                : CustomColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 14),
                        ...ordem.orderItens.map((item) {
                          Map<String, int> contagemItens = {};
                          for (var item in ordem.orderItens) {
                            contagemItens[item.productName] =
                                (contagemItens[item.productName] ?? 0) + 1;
                          }

                          // 2. Criamos uma lista de itens únicos para não repetir linhas no layout

                          int quantidade = contagemItens[item.productName] ?? 0;
                          double preco =
                              double.tryParse(item.productPrice.toString()) ??
                              0.0;
                          double subTotal = quantidade * preco;
                          somaTotalItens = ordem.orderItens.fold(0, (
                            total,
                            item,
                          ) {
                            return total +
                                (double.tryParse(
                                      item.productPrice.toString(),
                                    ) ??
                                    0.0);
                          });
                          return Column(
                            children: [
                              const SizedBox(height: 14),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  WidgetItemDetail(
                                    context,
                                    Icon(
                                      Icons.inventory_2_outlined,
                                      color: CustomColors.black,
                                    ),
                                    item.productName,
                                    "$quantidade X R\$ ${item.productPrice}",
                                  ),
                                  Text(
                                    "R\$ ${subTotal.toStringAsFixed(2)}",
                                    style: TextStyle(
                                      color: ThemeSistema().temaSistema(context)
                                          ? CustomColors.backgroundColor
                                          : CustomColors.black,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }),
                        const SizedBox(height: 14),
                        Divider(),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            WidgetItemDetail(
                              context,
                              Icon(
                                Icons.attach_money_outlined,
                                color: CustomColors.black,
                              ),
                              "",
                              "Total",
                            ),
                            Text(
                              "R\$ ${somaTotalItens.toStringAsFixed(2)}",
                              style: TextStyle(
                                color: ThemeSistema().temaSistema(context)
                                    ? CustomColors.backgroundColor
                                    : CustomColors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }
}
