import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_card_seller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/components/widget_dashboard_mobile.dart';
import 'package:flutter/material.dart';

class WidgetSellerAndroid extends StatelessWidget {
  const WidgetSellerAndroid({super.key});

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
                    title: "R\$ 48.290",
                    subTitle: "Vendas totais",
                  ),
                  const SizedBox(width: 10),
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
                    childIcone: Icon(
                      Icons.shopping_cart_outlined,
                      color: CustomColors.primaryColor,
                    ),
                    title: "23",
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
                    title: "7",
                    subTitle: "Estoque baixo",
                  ),
                  const SizedBox(width: 15),
                  WidgetCardSeller(
                    width: context.percentWidth(0.43),
                    childIcone: Icon(
                      Icons.star_border,
                      color: CustomColors.primaryColor,
                    ),
                    title: "4.8",
                    subTitle: "Avaliação",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            WidgetDashboardMobile(),
          ],
        ),
      ),
    );
  }
}
