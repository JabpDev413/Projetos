// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';
import 'package:nahora/app/src/admin/produto/models/adm_produto_request.dart';
import 'package:nahora/app/src/admin/produto/models/adm_produtos_model.dart';
import 'package:nahora/app/src/admin/produto/models/adm_promocao_request.dart';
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
  bool produtoPromocao = false;
  String valueSelecionado = "todas";
  final pesqusiaController = TextEditingController();

  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final precoController = TextEditingController();
  final tamanhoController = TextEditingController();
  final unidadeController = TextEditingController();
  final precoPromocional = TextEditingController();
  int categoriaController = 0;
  bool ativoController = true;

  List<AdmProdutosModel> sugestoes = [];

  Uint8List? fotoSelecionada;
  String? fotoBase64;
  final ImagePicker _picker = ImagePicker();

  @override
  void onReady() async {
    super.onReady();
    await controller.listarProdutosCategorias();
    setState(() {
      sugestoes = controller.state.itens!.produtos!;
    });
  }

  @override
  void dispose() {
    pesqusiaController.dispose();
    nomeController.dispose();
    descricaoController.dispose();
    precoController.dispose();
    tamanhoController.dispose();
    unidadeController.dispose();
    fotoSelecionada!.clear();
    precoPromocional.dispose();
    fotoBase64 = "";
    super.dispose();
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
                                    return StatefulBuilder(
                                      builder: (context, asyncSnapshot) {
                                        return AdmShowDialog(
                                          titleDialog: "Novo Produto",
                                          titleButton: "Criar Produto",
                                          widgets: [
                                            WidgestProdutoDialog(
                                              ativoController: ativoController,
                                              categoriaController:
                                                  categoriaController,
                                              categorias:
                                                  state.itens?.categorias ?? [],
                                              descricaoController:
                                                  descricaoController,
                                              nomeController: nomeController,
                                              precoController: precoController,
                                              tamanhoController:
                                                  tamanhoController,
                                              unidadeController:
                                                  unidadeController,
                                              onChangedAtivo: (value) {
                                                asyncSnapshot(() {
                                                  ativoController = value;
                                                });
                                              },
                                              onChangedCategoria: (value) {
                                                asyncSnapshot(() {
                                                  // categoriaSeliconada =
                                                  //     value ?? "";
                                                  categoriaController =
                                                      value ?? 0;
                                                });
                                              },
                                              fotoSelecionada: fotoSelecionada,
                                              onTapImage: () async {
                                                final response =
                                                    await escolherFoto();
                                                if (response != null) {
                                                  asyncSnapshot(() {
                                                    fotoSelecionada =
                                                        response; // para exibir na tela
                                                    fotoBase64 = base64Encode(
                                                      response,
                                                    ); // para enviar para a API
                                                  });
                                                  log("foto api: $fotoBase64");
                                                }
                                              },
                                              produtoPromocao: produtoPromocao,
                                              precoPromocional:
                                                  precoPromocional,
                                              onChangedPromocao: (value) {
                                                asyncSnapshot(() {
                                                  produtoPromocao = value;
                                                });
                                              },
                                            ),
                                          ],
                                          onConfirma: () async {
                                            await salvarProduto();
                                          },
                                          onPressedClose: () {
                                            limparCampos();
                                            Navigator.pop(context);
                                          },
                                        );
                                      },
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
                                controller: pesqusiaController,
                                onChanged: (value) {
                                  pesquisar(value);
                                },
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
                                  value: valueSelecionado,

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
                                  items: [
                                    DropdownMenuItem(
                                      value:
                                          "todas", // Valor vazio para representar "Todas"
                                      child: Text("Todas as categorias"),
                                    ),
                                    ...(state.itens?.categorias ?? []).map((
                                      item,
                                    ) {
                                      return DropdownMenuItem(
                                        value: item.nome,
                                        child: Text(item.nome ?? ""),
                                      );
                                    }),
                                  ],

                                  onChanged: (value) {
                                    if (value != "todas") {
                                      setState(() {
                                        valueSelecionado = value ?? "";
                                        sugestoes = state.itens!.produtos!
                                            .where(
                                              (item) => item.categoria == value,
                                            )
                                            .toList();
                                      });
                                    } else {
                                      setState(() {
                                        valueSelecionado = value ?? "";
                                        sugestoes = state.itens?.produtos ?? [];
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        AdmProduto(
                          // produtos: state.itens!.produtos ?? [],
                          produtos: sugestoes,

                          onChangedAtivo: (value, id) async {
                            await controller.inativarProduto(id);
                            buscarProdutos();
                          },
                          onPressedPromocao: (value, promo) async {
                            ativarPromocao(value, promo);
                          },
                          onPressedEdit: (produto) {
                            editarProduto(produto);
                          },
                          onPressedDelete: (produto) async {
                            await controller.deletarProduto(produto);
                            buscarProdutos();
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

  void pesquisar(String value) {
    if (value.isNotEmpty) {
      if (valueSelecionado == "todas") {
        setState(() {
          sugestoes = (controller.state.itens?.produtos ?? [])
              .where((p) => p.nome!.toLowerCase().contains(value.toLowerCase()))
              .toList();
        });
      } else {
        setState(() {
          sugestoes = (controller.state.itens?.produtos ?? [])
              .where(
                (p) =>
                    p.nome!.toLowerCase().contains(value.toLowerCase()) &&
                    p.categoria == valueSelecionado,
              )
              .toList();
        });
      }
    } else if (valueSelecionado == "todas") {
      setState(() {
        sugestoes = (controller.state.itens?.produtos ?? []);
      });
    } else {
      setState(() {
        sugestoes = (controller.state.itens?.produtos ?? [])
            .where((p) => p.categoria == valueSelecionado)
            .toList();
      });
    }
  }

  Future<Uint8List?> escolherFoto() async {
    final XFile? imagem = await _picker.pickImage(source: ImageSource.gallery);
    if (imagem != null) {
      final bytes = await imagem.readAsBytes();

      return bytes;
    } else {
      return null;
    }
    // if (!mounted) return;
    // Navigator.of(context).pop();
  }

  Future<void> salvarProduto() async {
    if (nomeController.text.isEmpty) {
      showInfo("Nome do produto obrigatorio");
      return;
    }
    if (descricaoController.text.isEmpty) {
      showInfo("Descrição do produto obrigatoria");
      return;
    }
    if (precoController.text.isEmpty) {
      showInfo("Preço do produto obrigatorio");
      return;
    }
    if (categoriaController == 0) {
      showInfo("Categoria obrigatoria");
      return;
    }
    if (tamanhoController.text.isEmpty) {
      showInfo("Tamanho do produto obrigatorio");
      return;
    }
    if (unidadeController.text.isEmpty) {
      showInfo("Unidade do produto obrigatoria");
      return;
    }
    AdmProdutoRequest request = AdmProdutoRequest(
      id: 0,
      foto: fotoBase64,
      nome: nomeController.text,
      descricao: descricaoController.text,
      preco: double.tryParse(precoController.text.replaceAll(',', '.')) ?? 0.0,
      tamanho: double.tryParse(tamanhoController.text) ?? 0.0,
      um: unidadeController.text,
      categoria: categoriaController,
      promocao: produtoPromocao,
      precoPromocional: double.tryParse(precoPromocional.text) ?? 0.0,
      ativo: ativoController,
    );

    final response = await controller.incluirProduto(request);
    if (response) {
      await controller.listarProdutosCategorias();
      setState(() {
        sugestoes = controller.state.itens!.produtos!;
      });
      limparCampos();
      Navigator.of(context).pop();
      return;
    } else {
      return;
    }
  }

  void limparCampos() {
    setState(() {
      fotoBase64 == '';
      categoriaController = 0;
      produtoPromocao = false;
      fotoSelecionada = null;
      nomeController.clear();
      descricaoController.clear();
      precoController.clear();
      tamanhoController.clear();
      unidadeController.clear();
      precoPromocional.clear();
    });
  }

  void buscarProdutos() async {
    await controller.listarProdutosCategorias();
    setState(() {
      sugestoes = controller.state.itens!.produtos!;
    });
  }

  Future<void> editarProduto(AdmProdutosModel produto) async {
    AdmCategoriasModel cat = controller.state.itens!.categorias!.firstWhere(
      (c) => c.nome == produto.categoria,
      orElse: () => AdmCategoriasModel(id: 0, nome: "Não encontrada"),
    );
    setState(() {
      ativoController = produto.ativo ?? false;
      categoriaController = cat.id ?? 0;
      descricaoController.text = produto.descricao ?? "";
      nomeController.text = produto.nome ?? "";
      precoController.text = produto.preco.toString();
      tamanhoController.text = produto.quantidade.toString();
      unidadeController.text = produto.um ?? "";
      produtoPromocao = produto.promocao ?? false;
      precoPromocional.text = produto.precoPromocao.toString();
    });

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return AdmShowDialog(
              titleDialog: "Editar Produto",
              titleButton: "Salvar Alterações",
              widgets: [
                WidgestProdutoDialog(
                  ativoController: ativoController,
                  categoriaController: categoriaController,
                  categorias: controller.state.itens?.categorias ?? [],

                  descricaoController: descricaoController,
                  nomeController: nomeController, //
                  precoController: precoController, //
                  tamanhoController: tamanhoController,
                  unidadeController: unidadeController,
                  onChangedAtivo: (value) {
                    asyncSnapshot(() {
                      ativoController = value;
                    });
                  },
                  onChangedCategoria: (value) {
                    asyncSnapshot(() {
                      // categoriaSeliconada =
                      //     value ?? "";
                      categoriaController = value ?? 0;
                    });
                  },
                  fotoSelecionada: fotoSelecionada,
                  onTapImage: () async {
                    final response = await escolherFoto();
                    if (response != null) {
                      asyncSnapshot(() {
                        fotoSelecionada = response; // para exibir na tela
                        fotoBase64 = base64Encode(
                          response,
                        ); // para enviar para a API
                      });
                    }
                  },
                  produtoPromocao: produtoPromocao,
                  precoPromocional: precoPromocional,
                  onChangedPromocao: (value) {
                    asyncSnapshot(() {
                      produtoPromocao = value;
                    });
                  },
                ),
              ],
              onConfirma: () async {
                AdmProdutoRequest request = AdmProdutoRequest(
                  id: produto.id,
                  foto: fotoBase64,
                  nome: nomeController.text,
                  descricao: descricaoController.text,
                  preco: double.tryParse(precoController.text) ?? 0.0,
                  tamanho: double.tryParse(tamanhoController.text) ?? 0.0,
                  um: unidadeController.text,
                  categoria: categoriaController,
                  promocao: produtoPromocao,
                  precoPromocional:
                      double.tryParse(precoPromocional.text) ?? 0.0,
                  ativo: ativoController,
                );

                final response = await controller.editarProduto(request);
                if (response) {
                  await controller.listarProdutosCategorias();
                  limparCampos();
                  setState(() {
                    sugestoes = controller.state.itens!.produtos!;
                  });

                  Navigator.of(context).pop();
                  return;
                } else {
                  return;
                }
              },
            );
          },
        );
      },
    );
  }

  void ativarPromocao(AdmProdutosModel value, bool promo) async {
    precoPromocional.clear();
    if (promo) {
      AdmPromocaoRequest request = AdmPromocaoRequest(
        produto: value.id,
        ativa: !promo,
        preco: double.tryParse(precoPromocional.text) ?? 0.0,
      );
      final response = await controller.inativarPromocao(request);
      if (response) {
        buscarProdutos();
        return;
      }
    }
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return AdmShowDialog(
              titleDialog: "Colocar em promoção",
              titleButton: "Ativar Promoção",
              widgets: [
                Column(
                  children: [
                    Container(
                      width: context.percentWidth(0.4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: ColorsConstants.black.withOpacity(0.4),
                        border: Border.all(
                          color: ColorsConstants.primaryColor.withOpacity(0.4),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              value.nome ?? "",
                              style: TextStyle(fontSize: 16),
                            ),
                            Text(
                              "Preço atual: R\$ ${value.preco}",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor.withOpacity(
                                  0.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Preço Promocional",
                      ),
                      controller: precoPromocional,
                    ),
                  ],
                ),
              ],
              onConfirma: () async {
                if (precoPromocional.text.isEmpty) {
                  showInfo("Informe o preço promocional");
                  return;
                }
                AdmPromocaoRequest request = AdmPromocaoRequest(
                  produto: value.id,
                  ativa: !promo,
                  preco: double.tryParse(precoPromocional.text) ?? 0.0,
                );

                final response = await controller.inativarPromocao(request);
                if (response) {
                  buscarProdutos();
                  Navigator.of(context).pop();
                }
              },
            );
          },
        );
      },
    );
  }
}
