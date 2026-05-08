import 'dart:developer';

import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:ecommerce/src/models/categorias_model.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/components/components_card_produto.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/components/components_cusotmer_text_field.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WidgetDashboardCustomerWeb extends StatelessWidget {
  final bool isHovered;
  final int? idCardFocado;
  final List<CustomerDashboardResponse> productsList;
  final void Function(int)? onEnter;
  final void Function()? onExit;
  final List<CategoriasModel> categorias;
  final void Function(int)? onTap;
  final int selectedIndex;
  final ScrollController categoryScrollController;
  const WidgetDashboardCustomerWeb({
    super.key,
    required this.isHovered,
    required this.productsList,
    this.onEnter,
    this.onExit,
    this.idCardFocado,
    required this.categorias,
    this.onTap,
    required this.selectedIndex,
    required this.categoryScrollController,
  });

  @override
  Widget build(BuildContext context) {
    log(categorias.toString());
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ComponentsCusotmerTextField(width: 450, height: 40),
          ),
          SizedBox(
            width: 450,
            height: 50,
            child: Scrollbar(
              thumbVisibility: true, // Força a barra a ficar visível
              trackVisibility: true, // Mostra o "caminho" da barra
              controller: categoryScrollController,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                controller: categoryScrollController,
                itemCount: categorias.length + 1,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  bool isSelected = selectedIndex == index;

                  // Define o texto: se for o primeiro, é "Todos", senão pega da lista
                  String nomeCategoria = (index == 0)
                      ? "Todos"
                      : categorias[index - 1].nome;

                  return GestureDetector(
                    onTap: () {
                      onTap?.call(index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 8,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF1D1B20) // Escuro para selecionado
                            : const Color(
                                0xFFF1F3F4,
                              ), // Claro para não selecionado
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        nomeCategoria,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: isSelected
                              ? Colors.white
                              : Colors.blueGrey[600],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500), // Até 600px
              child: GridView.builder(
                padding: const EdgeInsets.all(30),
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
                    isHovered: idCardFocado == produto.id,
                    products: produto,
                    onEnter: (p0) {
                      onEnter?.call(produto.id);
                    },
                    onExit: onExit,
                    isWeb: true,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
