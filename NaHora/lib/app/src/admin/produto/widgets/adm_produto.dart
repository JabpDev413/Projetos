// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/admin/produto/models/adm_produtos_model.dart';

class AdmProduto extends StatelessWidget {
  final Function(AdmProdutosModel)? onPressedEdit;
  final Function(int)? onPressedDelete;
  final Function(bool, int)? onChangedAtivo;
  final Function(AdmProdutosModel, bool)? onPressedPromocao;
  final List<AdmProdutosModel> produtos;
  const AdmProduto({
    super.key,
    this.onPressedEdit,
    this.onPressedDelete,
    this.onChangedAtivo,
    required this.produtos,
    this.onPressedPromocao,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: ColorsConstants.letrasColor,
        border: Border.all(
          color: ColorsConstants.primaryColor.withOpacity(0.2),
        ),
      ),
      child: SingleChildScrollView(
        child: Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: const {
            0: FlexColumnWidth(2.5), // Produto
            1: FlexColumnWidth(1), // Categoria
            2: FlexColumnWidth(0.8), // Preço
            3: FlexColumnWidth(0.8), // Tamanho
            4: FlexColumnWidth(0.7), // Status (menor)
            5: FlexColumnWidth(1.5), // Ações
          },
          children: [
            /// HEADER
            TableRow(
              decoration: BoxDecoration(
                color: ColorsConstants.black.withOpacity(0.4),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              children: const [
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Produto"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Categoria"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Preço"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Tamanho"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text("Status"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text("Ações"),
                  ),
                ),
              ],
            ),

            /// LINHA
            ...produtos.map((produto) {
              return TableRow(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: ColorsConstants.primaryColor.withOpacity(0.1),
                    ),
                  ),
                ),
                children: [
                  /// Produto
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              produto.nome ?? "",
                              style: context.cusotomFontes.textBold.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Visibility(
                              visible: produto.promocao == true,
                              child: Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: ColorsConstants.laranja.withOpacity(
                                    0.15,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(
                                      Icons.local_offer_outlined,
                                      color: ColorsConstants.laranja,
                                      size: 15,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      "PROMO",
                                      style: context.cusotomFontes.textBold
                                          .copyWith(
                                            fontSize: 12,
                                            color: ColorsConstants.laranja,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          produto.descricao ?? "",
                          style: context.cusotomFontes.textRegular.copyWith(
                            fontSize: 12,
                            color: ColorsConstants.primaryColor.withOpacity(
                              0.3,
                            ),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(produto.categoria ?? ""),
                  ),

                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "R\$ ${produto.preco}",
                          style: produto.promocao == true
                              ? TextStyle(
                                  fontSize: 13,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: ColorsConstants
                                      .laranja, // O risco pode ter cor diferente!
                                  decorationThickness: 2.0,
                                  color: ColorsConstants.primaryColor
                                      .withOpacity(0.6),
                                )
                              : TextStyle(fontSize: 14),
                        ),
                        Visibility(
                          visible: produto.promocao == true,
                          child: Text(
                            "R\$ ${produto.precoPromocao}",
                            style: context.cusotomFontes.textBold.copyWith(
                              fontSize: 16,
                              color: ColorsConstants.laranja,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Text("${produto.quantidade} ${produto.um}"),
                  ),

                  /// Status
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Container(
                      alignment: Alignment.center,
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: produto.ativo == true
                            ? ColorsConstants.appBarVeganColor.withOpacity(0.3)
                            : ColorsConstants.appBarMeatColor.withOpacity(0.3),
                      ),
                      child: Text(produto.ativo == true ? "Ativo" : "Inativo"),
                    ),
                  ),

                  /// Ações
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        padding: EdgeInsets.all(0),
                        onPressed: () {
                          onPressedPromocao?.call(
                            produto,
                            produto.promocao ?? false,
                          );
                        },
                        icon: Icon(
                          produto.promocao == false
                              ? Icons.local_offer_outlined
                              : Icons.local_offer,
                          size: 20,
                          color: produto.promocao == false
                              ? ColorsConstants.primaryColor
                              : ColorsConstants.laranja,
                        ),
                      ),
                      IconButton(
                        padding: EdgeInsets.all(0),
                        onPressed: () {
                          onPressedEdit?.call(produto);
                        },
                        icon: Icon(
                          Icons.edit,
                          size: 20,
                          color: ColorsConstants.primaryColor,
                        ),
                      ),
                      Transform.scale(
                        scale: 0.5,
                        child: Switch(
                          // activeColor: ColorsConstants.laranja,
                          activeThumbColor: ColorsConstants.black,
                          activeTrackColor: ColorsConstants.laranja,
                          value: produto.ativo ?? true,
                          onChanged: (value) {
                            onChangedAtivo?.call(value, produto.id ?? 0);
                          },
                        ),
                      ),
                      IconButton(
                        padding: EdgeInsets.all(0),
                        onPressed: () {
                          onPressedDelete?.call(produto.id ?? 0);
                        },
                        icon: Icon(
                          Icons.delete_forever_outlined,
                          size: 20,
                          color: ColorsConstants.appBarMeatColor.withOpacity(
                            0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
