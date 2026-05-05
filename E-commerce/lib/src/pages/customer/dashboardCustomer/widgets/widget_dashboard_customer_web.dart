import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/components/components_card_produto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WidgetDashboardCustomerWeb extends StatelessWidget {
  final bool isHovered;
  final int? idCardFocado;
  final List<CustomerDashboardResponse> productsList;
  final void Function(PointerEnterEvent)? onEnter;
  final void Function(PointerExitEvent)? onExit;
  const WidgetDashboardCustomerWeb({
    super.key,
    required this.isHovered,
    required this.productsList,
    this.onEnter,
    this.onExit, this.idCardFocado,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600), // Até 600px
        child: GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Mantém 2 por linha como pedido
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.8,
          ),
          itemCount: productsList.length,
          itemBuilder: (context, index) {
            CustomerDashboardResponse produto = productsList[index];
            return ComponentsCardProduto(
              isHovered: isHovered,
              products: produto,
              onEnter: (p0) {
                onEnter?.call(produto.id);
              },
              onExit: onExit,
            );
          },
        ),
      ),
    );
  }
}
