// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/src/dto/response/seller_dashboard_response.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_card_seller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_dashboard_web.dart';
import 'package:flutter/material.dart';

class WidgetDashboardSellerWeb extends StatelessWidget {
  final SellerDashboardResponse sellerDashboardResponse;
  final String filtroSelecionado;
  final void Function(String?)? onChangedFiltro;
  final void Function()? onPressedVerPedidos;
  const WidgetDashboardSellerWeb({
    super.key,
    required this.sellerDashboardResponse,
    required this.filtroSelecionado,
    this.onChangedFiltro,
    this.onPressedVerPedidos,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            SizedBox(
              width: 1000,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  WidgetCardSeller(
                    childIcone: Icon(
                      Icons.attach_money,
                      color: CustomColors.primaryColor,
                    ),
                    title: "R\$ ${sellerDashboardResponse.totalVendas}",
                    subTitle: "Vendas totais",
                  ),
                  const SizedBox(width: 15),
                  WidgetCardSeller(
                    childIcone: Icon(
                      Icons.shopping_cart_outlined,
                      color: CustomColors.primaryColor,
                    ),
                    title: sellerDashboardResponse.ordensAtivas.toString(),
                    subTitle: "Pedidos Ativos",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: 1000,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  WidgetCardSeller(
                    childIcone: Icon(
                      Icons.warning_amber_rounded,
                      color: CustomColors.primaryColor,
                    ),
                    title: sellerDashboardResponse.stockCount.toString(),
                    subTitle: "Estoque baixo",
                  ),
                  const SizedBox(width: 15),
                  WidgetCardSeller(
                    childIcone: Icon(
                      Icons.star_border,
                      color: CustomColors.primaryColor,
                    ),
                    title: sellerDashboardResponse.avaliacao.toString(),
                    subTitle: "Avaliação",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            WidgetDashboard(
              recentOrderDto: sellerDashboardResponse.recentOrderDto,
              salesDataDto: sellerDashboardResponse.salesDataDto,
              filtroSelecionado: filtroSelecionado,
              onChangedFiltro: onChangedFiltro,
              onPressedVerPedidos: onPressedVerPedidos,
            ),
          ],
        ),
      ),
    );
  }
}
