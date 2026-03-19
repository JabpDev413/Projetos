// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/widgets/widgest_categoria_dialog.dart';
import 'package:nahora/app/src/admin/pagamentos/models/adm_metodos_pagamento.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_controller.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_state.dart';
import 'package:nahora/app/src/widgets/adm_show_dialog.dart';

class PagamentosPage extends StatefulWidget {
  const PagamentosPage({super.key});

  @override
  State<PagamentosPage> createState() => _PagamentosPageState();
}

class _PagamentosPageState
    extends BaseState<PagamentosPage, PagamentosController> {
  final nomeController = TextEditingController();

  @override
  void onReady() async {
    super.onReady();
    await controller.listarMetodosPagamento();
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
          body: BlocConsumer<PagamentosController, PagamentosState>(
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
                              "Métodos de Pagamento",
                              style: context.cusotomFontes.textExtraBold
                                  .copyWith(fontSize: 24),
                            ),
                            SizedBox(
                              width: isMobile
                                  ? context.percentWidth(0.6)
                                  : null,
                              child: Text(
                                "Gerencie as formas de pagamento aceitas pelo estabelecimento",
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
                                      titleDialog: "Novo Metodo de Pagamento",
                                      titleButton: "Criar Metodo",
                                      widgets: [
                                        WidgestCategoriaDialog(
                                          nomeController: nomeController,
                                          cat: false,
                                        ),
                                      ],
                                      onConfirma: () async {
                                        final response =
                                            await incluirMetodoPagamento();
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
                    children: List.generate(state.pagamentos!.length, (index) {
                      AdmMetodosPagamento pagamento = state.pagamentos![index];
                      return SizedBox(
                        width: cardWidth,
                        child: Card(
                          color: ColorsConstants.black.withOpacity(0.8),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: pagamento.ativo == true
                                          ? ColorsConstants.appBarVeganColor
                                          : ColorsConstants.focusColor,
                                      radius: 8,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(pagamento.metodo ?? ""),
                                  ],
                                ),
                                Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          nomeController.text =
                                              pagamento.metodo ?? "";
                                        });
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return StatefulBuilder(
                                              builder: (context, asyncSnapshot) {
                                                return AdmShowDialog(
                                                  titleDialog:
                                                      "Editar Método de Pagamento",
                                                  titleButton: "Salvar",
                                                  widgets: [
                                                    WidgestCategoriaDialog(
                                                      nomeController:
                                                          nomeController,
                                                      cat: false,
                                                    ),
                                                  ],
                                                  onConfirma: () async {
                                                    final response =
                                                        await editarMetodoPagamento(
                                                          pagamento.id ?? 0,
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
                                        size: 18,
                                        color: ColorsConstants.primaryColor,
                                      ),
                                    ),
                                    Transform.scale(
                                      scale: 0.65,
                                      child: Switch(
                                        // activeColor: ColorsConstants.laranja,
                                        activeThumbColor: ColorsConstants.black,
                                        activeTrackColor:
                                            ColorsConstants.laranja,
                                        value: pagamento.ativo ?? false,
                                        onChanged: (value) async {
                                          await inativarMetodoPagamento(
                                            pagamento.id ?? 0,
                                            value,
                                          );
                                        },
                                      ),
                                    ),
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

  Future<bool> incluirMetodoPagamento() async {
    if (nomeController.text.isEmpty) {
      showInfo("Informe o método de pagamento");
      return false;
    }
    final response = await controller.incluirMetodoPagamento(
      nomeController.text,
    );
    if (response) {
      refrashPage();
    }
    return response;
  }

  Future<bool> editarMetodoPagamento(int id) async {
    if (nomeController.text.isEmpty) {
      showInfo("Informe o método de pagamento");
      return false;
    }
    final response = await controller.editarMetodoPagamento(
      nomeController.text,
      id,
    );
    if (response) {
      refrashPage();
    }
    return response;
  }

  Future<bool> inativarMetodoPagamento(int id, bool ativo) async {
    final response = await controller.inativarMetodoPagamento(id, ativo);
    if (response) {
      refrashPage();
    }
    return response;
  }

  void refrashPage() async {
    await controller.listarMetodosPagamento();
  }
}
