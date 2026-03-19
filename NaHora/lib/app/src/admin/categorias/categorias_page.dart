// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/categorias_controller.dart';
import 'package:nahora/app/src/admin/categorias/categorias_state.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';
import 'package:nahora/app/src/admin/categorias/widgets/widgest_categoria_dialog.dart';
import 'package:nahora/app/src/widgets/adm_show_dialog.dart';

class CategoriasPage extends StatefulWidget {
  const CategoriasPage({super.key});

  @override
  State<CategoriasPage> createState() => _CategoriasPageState();
}

class _CategoriasPageState
    extends BaseState<CategoriasPage, CategoriasController> {
  final nomeController = TextEditingController();

  final List<Map<String, dynamic>> iconesDisponiveis = [
    {'nome': 'burger', 'icone': FontAwesomeIcons.burger},
    {'nome': 'pizza', 'icone': FontAwesomeIcons.pizzaSlice},
    {'nome': 'drink', 'icone': FontAwesomeIcons.glassWater},
    {'nome': 'icecream', 'icone': FontAwesomeIcons.iceCream},
    {'nome': 'coffee', 'icone': FontAwesomeIcons.coffee},
    {'nome': 'utensils', 'icone': FontAwesomeIcons.utensils},
    {'nome': 'motorcycle', 'icone': FontAwesomeIcons.motorcycle},
    {'nome': 'store', 'icone': FontAwesomeIcons.store},
  ];

  String iconeSelecionado = 'burger';

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  @override
  void onReady() async {
    super.onReady();
    await controller.listarCategorias();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int crossAxisCount;

    if (width < 600) {
      crossAxisCount = 1;
    } else if (width < 900) {
      crossAxisCount = 2;
    } else if (width < 1200) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 4;
    }

    double cardWidth = (width / crossAxisCount) - 20;
    return LayoutBuilder(
      builder: (context, c) {
        bool isMobile = c.maxWidth < 800;
        return Scaffold(
          body: BlocConsumer<CategoriasController, CategoriasState>(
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
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Categorias",
                              style: context.cusotomFontes.textExtraBold
                                  .copyWith(fontSize: 24),
                            ),
                            SizedBox(
                              width: isMobile
                                  ? context.percentWidth(0.6)
                                  : null,
                              child: Text(
                                "Gerencie o cardápio do seu estabelecimento",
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
                            nomeController.clear();
                            showDialog(
                              context: context,
                              builder: (context) {
                                return StatefulBuilder(
                                  builder: (context, asyncSnapshot) {
                                    return AdmShowDialog(
                                      titleDialog: "Nova Categoria",
                                      titleButton: "Criar Categoria",
                                      widgets: [
                                        WidgestCategoriaDialog(
                                          nomeController: nomeController,
                                          iconeSelecionado: iconeSelecionado,
                                          iconesDisponiveis: iconesDisponiveis,
                                          onChangedIcone: (value) {
                                            asyncSnapshot(() {
                                              iconeSelecionado = value!;
                                            });
                                          },
                                          cat: true,
                                        ),
                                      ],
                                      onConfirma: () async {
                                        final response =
                                            await incluirCategoria();
                                        if (response) {
                                          asyncSnapshot(() {});
                                          Navigator.of(context).pop();
                                        }
                                      },
                                      onPressedClose: () {
                                        nomeController.clear();
                                        Navigator.of(context).pop();
                                      },
                                    );
                                  },
                                );
                              },
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.add,
                                size: isMobile ? 13 : 20,
                                color: ColorsConstants.primaryColor,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                "Nova Categoria",
                                style: context.cusotomFontes.textItalic
                                    .copyWith(fontSize: isMobile ? 12 : 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: List.generate(state.categorias!.length, (index) {
                      AdmCategoriasModel categoriasModel =
                          state.categorias![index];
                      return SizedBox(
                        width: cardWidth,
                        child: Card(
                          color: ColorsConstants.black.withOpacity(0.8),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          ColorsConstants.appBarVeganColor,
                                      radius: 8,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(categoriasModel.nome ?? ""),
                                  ],
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          nomeController.text =
                                              categoriasModel.nome ?? "";
                                        });
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return StatefulBuilder(
                                              builder: (context, asyncSnapshot) {
                                                return AdmShowDialog(
                                                  titleDialog:
                                                      "Editar Categoria",
                                                  titleButton: "Salvar",
                                                  widgets: [
                                                    WidgestCategoriaDialog(
                                                      nomeController:
                                                          nomeController,
                                                      iconeSelecionado:
                                                          iconeSelecionado,
                                                      iconesDisponiveis:
                                                          iconesDisponiveis,
                                                      onChangedIcone: (value) {
                                                        asyncSnapshot(() {
                                                          iconeSelecionado =
                                                              value!;
                                                        });
                                                      },
                                                      cat: true,
                                                    ),
                                                  ],
                                                  onConfirma: () async {
                                                    final response =
                                                        await editarCategoria(
                                                          categoriasModel.id ??
                                                              0,
                                                        );
                                                    if (response) {
                                                      asyncSnapshot(() {});
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                    }
                                                  },
                                                  onPressedClose: () {
                                                    nomeController.clear();
                                                    Navigator.of(context).pop();
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        );
                                      },
                                      icon: Icon(
                                        Icons.edit_outlined,
                                        size: 20,
                                        color: ColorsConstants.primaryColor,
                                      ),
                                    ),
                                    // Transform.scale(
                                    //   scale: 0.7,
                                    //   child: Switch(
                                    //     // activeColor: ColorsConstants.laranja,
                                    //     activeThumbColor: ColorsConstants.black,
                                    //     activeTrackColor:
                                    //         ColorsConstants.laranja,
                                    //     value: true,
                                    //     onChanged: (value) {},
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Future<bool> incluirCategoria() async {
    if (nomeController.text.isEmpty) {
      showInfo("Informe a categoria");
      return false;
    }
    final response = await controller.incluirCategorias(
      nomeController.text,
      iconeSelecionado,
    );
    if (response) {
      refrashPage();
    }
    return response;
  }

  Future<bool> editarCategoria(int id) async {
    if (nomeController.text.isEmpty) {
      showInfo("Informe a categoria");
      return false;
    }
    final response = await controller.editarCategorias(
      nomeController.text,
      id,
      iconeSelecionado,
    );
    if (response) {
      refrashPage();
    }
    return response;
  }

  void refrashPage() async {
    await controller.listarCategorias();
  }
}
