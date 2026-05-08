import 'package:ecommerce/core/ui/style/size_extension.dart';
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/components/components_card_produto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class WidgetDashboardCustomerMobile extends StatelessWidget {
  final bool isHovered;
  final List<CustomerDashboardResponse> productsList;
  final void Function(int)? onEnter;
  final void Function()? onExit;
  final int? idCardFocado;
  const WidgetDashboardCustomerMobile({
    super.key,
    required this.isHovered,
    required this.productsList,
    this.onEnter,
    this.onExit,
    this.idCardFocado,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Center(
      child: SizedBox(
        width: context.percentWidth(0.9),
        height: double.infinity,
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(vertical: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cards por linha
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7, // Ajuste conforme a altura do seu card
          ),
          itemCount: productsList.length, // Exemplo
          itemBuilder: (context, index) {
            CustomerDashboardResponse produto = productsList[index];
            return ComponentsCardProduto(
              isHovered: idCardFocado == produto.id,
              products: produto,
              onEnter: (p0) {
                onEnter?.call(produto.id);
              },
              onExit: () {
                onExit?.call();
              },
              isWeb: kIsWeb && width < 850
                  ? false
                  : !kIsWeb && width < 800
                  ? false
                  : true,
            );
          },
        ),
      ),
    );
  }
}
