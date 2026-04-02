// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/widgets/components/produto_filter_seller.dart';
import 'package:flutter/material.dart';

class WidgetProdutoSellerWeb extends StatelessWidget {
  final int selectedFiltro;
  final Function()? onTapTodos;
  final Function()? onTapAtivos;
  final Function()? onTapBaixoEstoque;
  final Function()? onTapEsgotados;
  final List<Map<String, dynamic>> lista;
  const WidgetProdutoSellerWeb({
    super.key,
    required this.selectedFiltro,
    this.onTapTodos,
    this.onTapAtivos,
    this.onTapBaixoEstoque,
    this.onTapEsgotados,
    required this.lista,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: SizedBox(
              width: 700,
              height: 45,
              child: TextField(
                cursorHeight: 18,

                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(0),
                  hintText: "Buscar produtos...",
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 700,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProdutoFilterSeller(
                  selectedFiltro: selectedFiltro,
                  titleFiltro: "Todos",
                  onTap: onTapTodos,
                  value: 1,
                ),
                const SizedBox(width: 5),
                ProdutoFilterSeller(
                  selectedFiltro: selectedFiltro,
                  titleFiltro: "Ativos",
                  onTap: onTapAtivos,
                  value: 2,
                ),
                const SizedBox(width: 5),
                ProdutoFilterSeller(
                  selectedFiltro: selectedFiltro,
                  titleFiltro: "Baixo Estoque",
                  onTap: onTapBaixoEstoque,
                  value: 3,
                ),
                const SizedBox(width: 5),
                ProdutoFilterSeller(
                  selectedFiltro: selectedFiltro,
                  titleFiltro: "Esgotados",
                  onTap: onTapEsgotados,
                  value: 4,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              width: 700,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.screenColor.withOpacity(0.4)
                      : CustomColors.primaryColor.withOpacity(0.4),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 15),
                        const SizedBox(width: 5),
                        Text(
                          "90",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text("produtos encontrados"),
                      ],
                    ),
                    Text("Estoque total: 90"),
                  ],
                ),
              ),
            ),
          ),
          ...lista.map((item) {
            return Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: 700,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: ThemeSistema().temaSistema(context)
                        ? CustomColors.backgroundColor.withOpacity(0.4)
                        : CustomColors.primaryColor.withOpacity(0.4),
                  ),
                  color: !ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.primaryColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(child: Text(item['foto']), radius: 30),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['nome'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                item['preco'].toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 15),
                              Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: item['status'] == "Ativo"
                                            ? Colors.green
                                            : item['status'] == "Esgotado"
                                            ? Colors.red
                                            : Colors.grey,
                                      ),
                                      color: item['status'] == "Ativo"
                                          ? Colors.green.withOpacity(0.15)
                                          : item['status'] == "Esgotado"
                                          ? Colors.red.withOpacity(0.15)
                                          : Colors.grey.withOpacity(0.15),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 10,
                                        top: 3,
                                        bottom: 3,
                                        right: 10,
                                      ),
                                      child: Text(
                                        item['status'],
                                        style: TextStyle(
                                          color: item['status'] == "Ativo"
                                              ? Colors.green
                                              : item['status'] == "Esgotado"
                                              ? Colors.red
                                              : Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Row(
                                    children: [
                                      Icon(Icons.star_border, size: 15),
                                      const SizedBox(width: 3),
                                      Text(
                                        item['avaliacao'].toString(),
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 15),
                                  Text(
                                    "${item['vendas']} vendas",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(width: 15),
                                  Text(
                                    "Estoque: ${item['estoque']}",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Divider(),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              TextButton(
                                onPressed: () {},
                                style: ButtonStyle(
                                  foregroundColor: WidgetStateProperty.all(
                                    !ThemeSistema().temaSistema(context)
                                        ? CustomColors.backgroundWidgetColor
                                        : CustomColors.backgroundColor,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.edit_outlined),
                                    Text("Editar"),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              TextButton(
                                onPressed: () {},

                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_forever_outlined,
                                      color: Colors.red,
                                    ),
                                    Text(
                                      "Excluir",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ],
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
            );
          }),
        ],
      ),
    );
  }
}
