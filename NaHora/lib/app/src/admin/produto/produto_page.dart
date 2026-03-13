// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';
import 'package:nahora/app/src/admin/produto/produto_controller.dart';
import 'package:nahora/app/src/admin/produto/produto_state.dart';
import 'package:nahora/app/src/admin/produto/widgets/adm_produto.dart';
import 'package:nahora/app/src/admin/produto/widgets/widgest_produto_dialog.dart';
import 'package:nahora/app/src/widgets/adm_show_dialog.dart';

class ProdutoPage extends StatefulWidget {
  const ProdutoPage({super.key});

  @override
  State<ProdutoPage> createState() => _ProdutoPageState();
}

class _ProdutoPageState extends BaseState<ProdutoPage, ProdutoController> {
  bool ativo = true;

  List<AdmProduto> produtos = [];
  List<AdmCategoriasModel> categorias = [];
  List<AdmProduto> sugestoes = [];

  @override
  void onReady() {
    super.onReady();
    controller.listarProdutosCategorias();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, cnst) {
        bool isMobile = cnst.maxWidth < 800;
        return BlocConsumer<ProdutoController, ProdutosState>(
          listener: (context, state) {
            state.status.matchAny(
              any: hideLoader,
              loading: showLoader,
              loaded: hideLoader,
              refresh: hideLoader,
              success: hideLoader,
              failure: () {
                showError(state.errorMessage ?? 'INTERNAL_ERROR');
                hideLoader();
              },
            );
          },
          builder: (context, state) {
            return ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 1100),
              child: Scaffold(
                body: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Produtos & Ofertas",
                                  style: context.cusotomFontes.textExtraBold
                                      .copyWith(fontSize: 24),
                                ),
                                SizedBox(
                                  width: isMobile
                                      ? context.percentWidth(0.6)
                                      : null,
                                  child: Text(
                                    "Gerencie os produtos do seu estabelecimento",
                                    style: context.cusotomFontes.textBoldItalic
                                        .copyWith(
                                          fontSize: 16,
                                          color: ColorsConstants.primaryColor
                                              .withOpacity(0.5),
                                          overflow: isMobile
                                              ? TextOverflow.ellipsis
                                              : TextOverflow.visible,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  ColorsConstants.laranja,
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AdmShowDialog(
                                      titleDialog: "Novo Produto",
                                      titleButton: "Criar Produto",
                                      widgets: [WidgestProdutoDialog()],
                                    );
                                  },
                                );
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    Icons.add,
                                    size: isMobile ? 13 : 20,
                                    color: ColorsConstants.primaryColor,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "Novo Produto",
                                    style: context.cusotomFontes.textItalic
                                        .copyWith(fontSize: isMobile ? 12 : 14),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            SizedBox(
                              width: isMobile
                                  ? context.percentWidth(0.55)
                                  : context.percentWidth(0.3),
                              height: 50,
                              child: TextField(
                                decoration: InputDecoration(
                                  labelText: "Buscar produto...",
                                  labelStyle: TextStyle(
                                    color: ColorsConstants.primaryColor,
                                  ),
                                  prefixIcon: Icon(Icons.search),
                                ),
                                cursorHeight: 15,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              height: 48,
                              width: isMobile
                                  ? context.percentWidth(0.36)
                                  : context.percentWidth(0.2),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: ColorsConstants.letrasColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: ColorsConstants.cardColor.withOpacity(
                                    0.6,
                                  ),
                                ),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: "todas",
                                  dropdownColor: ColorsConstants.letrasColor,
                                  icon: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: ColorsConstants.primaryColor,
                                  ),
                                  isDense: true,
                                  style: TextStyle(
                                    color: ColorsConstants.primaryColor,
                                    fontSize: 14,
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: "todas",
                                      child: Text("Todas Categorias"),
                                    ),
                                    DropdownMenuItem(
                                      value: "carnes",
                                      child: Text("Carnes"),
                                    ),
                                    DropdownMenuItem(
                                      value: "sushi",
                                      child: Text("Sushi"),
                                    ),
                                  ],
                                  onChanged: (value) {},
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        AdmProduto(
                          produtos: state.produtos!.produtos ?? [],

                          onChangedAtivo: (value) {
                            setState(() {
                              ativo = !ativo;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
