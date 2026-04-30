import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/src/dto/response/seller_dashboard_response.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_card_seller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_dashboard_mobile.dart';
import 'package:flutter/material.dart';

class WidgetDashboardSellerAndroid extends StatelessWidget {
  final SellerDashboardResponse sellerDashboardResponse;
  final String filtroSelecionado;
  final void Function(String?)? onChangedFiltro;
  final void Function()? onPressedVerPedidos;
  const WidgetDashboardSellerAndroid({
    super.key,
    required this.sellerDashboardResponse,
    this.onChangedFiltro,
    this.onPressedVerPedidos,
    required this.filtroSelecionado,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(
              width: context.percentWidth(1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
                    childIcone: Icon(
                      Icons.attach_money,
                      color: CustomColors.primaryColor,
                    ),
                    title: "R\$ ${sellerDashboardResponse.totalVendas}",
                    subTitle: "Vendas totais",
                  ),
                  const SizedBox(width: 10),
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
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
              width: context.percentWidth(1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
                    childIcone: Icon(
                      Icons.warning_amber_rounded,
                      color: CustomColors.primaryColor,
                    ),
                    title: sellerDashboardResponse.stockCount.toString(),
                    subTitle: "Estoque baixo",
                  ),
                  const SizedBox(width: 15),
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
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
            WidgetDashboardMobile(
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
