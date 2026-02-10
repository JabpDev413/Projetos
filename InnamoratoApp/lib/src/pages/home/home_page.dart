import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/ui/base/base_state.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/fontes_letras.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';
import 'package:innamoratoapp/src/pages/home/home_controller.dart';
import 'package:innamoratoapp/src/pages/home/home_state.dart';
import 'package:innamoratoapp/src/pages/itens_detalhes/item_detalhe.dart';
import 'package:innamoratoapp/src/pages/ordem/ordem_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  final Function(List<Map<String, dynamic>> listaOrdenes)? onChanged;
  const HomePage({super.key, this.onChanged});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BaseState<HomePage, HomeController> {
  late Function(List<Map<String, dynamic>> listaOrdenes)? onChanged;
  int modalidadeSelecionada = 0;
  List<Map<String, dynamic>> modalidades = [];
  List<Map<String, dynamic>> produtos = [];
  List<Map<String, dynamic>> listaOrdenes = [];
  int qtdeItens = 0;

  @override
  void initState() {
    super.initState();
    onChanged = widget.onChanged;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscarModalidades();

      if (response.length >= 2) {
        setState(() {
          modalidades = response;
          modalidadeSelecionada = response.first['id'];
        });
      }
      final prod = await controller.buscarProdutosModalidade(
        modalidadeSelecionada,
      );
      setState(() {
        produtos = prod;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     navegaOrdemPage(listaOrdenes);
      //   },
      //   backgroundColor: ColorsConstants.letrasColor.withOpacity(0.5),
      //   child: CircleAvatar(
      //     child: Text(
      //       qtdeItens.toString(),
      //       style: context.cusotomFontes.black.copyWith(
      //         color: ColorsConstants.letrasColor,
      //         fontSize: 20,
      //       ),
      //     ),
      //   ),
      // ),
      body: BlocConsumer<HomeController, HomeState>(
        listener: (context, state) async {
          switch (state) {
            case HomeLoading():
              showLoader();
              break;

            case HomeLoaded():
              hideLoader();
              break;

            case HomeFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case HomeSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case HomeInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          // Provider.of<AuthProvider>(context, listen: false).limparSp();
          return SafeArea(
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  if (modalidades.length >= 2)
                    CupertinoSlidingSegmentedControl<int>(
                      groupValue: modalidadeSelecionada,
                      thumbColor: ColorsConstants.azulColor,
                      backgroundColor: ColorsConstants.primaryColor,
                      proportionalWidth: true,

                      children: {
                        for (var m in modalidades)
                          m['id']: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Text(
                              m['nome'],
                              style: context.cusotomFontes.bold.copyWith(
                                color: m['id'] == modalidadeSelecionada
                                    ? ColorsConstants.primaryColor
                                    : ColorsConstants.letrasColor,
                              ),
                            ),
                          ),
                      },
                      onValueChanged: (value) async {
                        final response = await controller
                            .buscarProdutosModalidade(value ?? 0);
                        setState(() {
                          modalidadeSelecionada = value!;
                          produtos = response;
                        });
                      },
                    ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView.builder(
                      itemCount: produtos.length,
                      itemBuilder: (context, index) {
                        Map<String, dynamic> produto = produtos[index];
                        return Center(
                          child: SizedBox(
                            width: context.percentWidth(0.9),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: context.percentWidth(0.5),
                                  child: InkWell(
                                    onTap: () {
                                      navegaItensDetalhes(produto);
                                    },
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              produto['nome'],
                                              style: context.cusotomFontes.black
                                                  .copyWith(
                                                    color: ColorsConstants
                                                        .azulColor,
                                                    fontSize: 16,
                                                  ),
                                            ),

                                            Text(
                                              "R\$${produto['preco'].toString().replaceAll(".", ",")}",
                                              style: context
                                                  .cusotomFontes
                                                  .medium
                                                  .copyWith(
                                                    color: ServiceColors
                                                        .reformaConstrucao,
                                                    fontSize: 14,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: context.percentWidth(0.3),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          adicionarItem(produto);
                                          log("$listaOrdenes - $qtdeItens");
                                        },
                                        icon: Icon(
                                          Icons.add_circle_outline_outlined,
                                          size: 25,
                                          color:
                                              ServiceColors.servicosDomesticos,
                                        ),
                                      ),
                                      Text(
                                        quantidadeDoProduto(
                                          produto['id'],
                                        ).toString(),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          removerItem(produto);
                                          log(listaOrdenes.toString());
                                        },
                                        icon: Icon(
                                          Icons.remove_circle_outline_outlined,
                                          size: 25,
                                          color: ServiceColors.seguranca,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void adicionarItem(Map<String, dynamic> produto) {
    setState(() {
      final index = listaOrdenes.indexWhere((p) => p['id'] == produto['id']);

      if (index >= 0) {
        // já existe → soma quantidade
        listaOrdenes[index]['quantidade']++;
      } else {
        // novo produto
        listaOrdenes.add({...produto, 'quantidade': 1});
      }

      qtdeItens++; // total geral
    });
    widget.onChanged?.call(listaOrdenes);
  }

  void removerItem(Map<String, dynamic> produto) {
    setState(() {
      final index = listaOrdenes.indexWhere((p) => p['id'] == produto['id']);

      if (index >= 0) {
        if (listaOrdenes[index]['quantidade'] > 1) {
          listaOrdenes[index]['quantidade']--;
        } else {
          listaOrdenes.removeAt(index);
        }

        qtdeItens--; // total geral (nunca negativo)
        if (qtdeItens < 0) qtdeItens = 0;
      }
    });
    widget.onChanged?.call(listaOrdenes);
  }

  int quantidadeDoProduto(int idProduto) {
    final item = listaOrdenes.where((p) => p['id'] == idProduto).toList();

    return item.isEmpty ? 0 : item.first['quantidade'];
  }

  void navegaItensDetalhes(Map<String, dynamic> item) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<HomeController>(context, listen: false),
          child: ItemDetalhe(produto: item),
        ),
      ),
    );
  }

  void navegaOrdemPage(List<Map<String, dynamic>> item) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<HomeController>(context, listen: false),
          child: OrdemPage(ordem: item),
        ),
      ),
    );
  }
}
