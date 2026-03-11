// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';

class AdmProduto extends StatelessWidget {
  final bool ativo;
  final Function()? onPressedEdit;
  final Function()? onPressedDelete;
  final Function(bool)? onChangedAtivo;
  const AdmProduto({
    super.key,
    required this.ativo,
    this.onPressedEdit,
    this.onPressedDelete,
    this.onChangedAtivo,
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
            0: FlexColumnWidth(3), // Produto
            1: FlexColumnWidth(2), // Categoria
            2: FlexColumnWidth(1), // Preço
            3: FlexColumnWidth(1), // Tamanho
            4: FlexColumnWidth(0.9), // Status (menor)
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
            TableRow(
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
                      Text(
                        "X-Burger Especial",
                        style: context.cusotomFontes.textBold.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "Pão artesanal, hamburguer 180g...",
                        style: context.cusotomFontes.textRegular.copyWith(
                          fontSize: 12,
                          color: ColorsConstants.primaryColor.withOpacity(0.3),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text("Lanches"),
                ),

                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text("R\$ 28.30"),
                ),

                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text("1 unidade"),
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
                      color: ativo
                          ? ColorsConstants.appBarVeganColor.withOpacity(0.3)
                          : ColorsConstants.appBarMeatColor.withOpacity(0.3),
                    ),
                    child: Text(ativo ? "Ativo" : "Inativo"),
                  ),
                ),

                /// Ações
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      padding: EdgeInsets.all(0),
                      onPressed: onPressedEdit,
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
                        value: ativo,
                        onChanged: onChangedAtivo,
                      ),
                    ),
                    IconButton(
                      padding: EdgeInsets.all(0),
                      onPressed: onPressedDelete,
                      icon: Icon(
                        Icons.delete_forever_outlined,
                        size: 20,
                        color: ColorsConstants.appBarMeatColor.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// ...produtos.map((produto) {
//       return TableRow(
//         children: [

//           /// Produto
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   produto.nome,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   produto.descricao,
//                   style: const TextStyle(fontSize: 12),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Text(produto.categoria),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Text("R\$ ${produto.preco}"),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Text(produto.tamanho),
//           ),

//           /// Status
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Container(
//               alignment: Alignment.center,
//               height: 25,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(12),
//                 color: produto.ativo ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
//               ),
//               child: Text(produto.ativo ? "Ativo" : "Inativo"),
//             ),
//           ),

//           /// Ações
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Row(
//               children: [

//                 /// Editar
//                 IconButton(
//                   icon: const Icon(Icons.edit, size: 18),
//                   onPressed: () {},
//                 ),

//                 /// Switch
//                 Switch(
//                   value: produto.ativo,
//                   onChanged: (value) {
//                     produto.ativo = value;
//                   },
//                 ),

//                 /// Deletar
//                 IconButton(
//                   icon: const Icon(Icons.delete, size: 18, color: Colors.red),
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     }).toList(),