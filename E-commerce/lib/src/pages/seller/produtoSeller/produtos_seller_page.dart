// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_request.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/models/produto_seller_responde.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_state.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/widgets/widget_produto_seller_mobile.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/widgets/widget_produto_seller_web.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:ecommerce/src/widgets/widgest_components_dialog.dart';
import 'package:ecommerce/src/widgets/widgest_show_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class ProdutosSellerPage extends StatefulWidget {
  const ProdutosSellerPage({super.key});

  @override
  State<ProdutosSellerPage> createState() => _ProdutosSellerPageState();
}

class _ProdutosSellerPageState
    extends BaseState<ProdutosSellerPage, ProdutosSellerController> {
  int selectedFiltro = 1;
  List<ProdutoSellerResponde> listProducts = [];

  bool ativoController = true;
  String categoriaController = "";
  final descricaoController = TextEditingController();
  final nomeController = TextEditingController();
  final tamanhoController = TextEditingController();
  final precoController = TextEditingController();
  final unidadeController = TextEditingController();
  final precoPromocional = TextEditingController();
  final estoqueController = TextEditingController();

  @override
  void dispose() {
    descricaoController.dispose();
    nomeController.dispose();
    tamanhoController.dispose();
    precoController.dispose();
    unidadeController.dispose();
    precoPromocional.dispose();
    estoqueController.dispose();
    super.dispose();
  }

  @override
  onReady() async {
    await controller.findAllProducts();
    setState(() {
      listProducts = controller.state.produtos;
    });
  }

  Uint8List? fotoSelecionada;
  String? fotoBase64;
  String fotoAtual = "";
  final ImagePicker _picker = ImagePicker();
  bool produtoPromocao = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProdutosSellerController, ProdutosSellerState>(
      listener: (context, state) {
        switch (state.status) {
          case ProdutosSellerStatus.loading:
            showLoader();
            break;
          case ProdutosSellerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case ProdutosSellerStatus.success:
            hideLoader();
            break;
          case ProdutosSellerStatus.loaded:
            setState(() {
              listProducts = state.produtos;
            });
            hideLoader();
            break;
          default:
            hideLoader();
        }
      },
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            await controller.findAllProducts();
            setState(() {
              listProducts = controller.state.produtos;
            });
          },
          child: _buildPlatformLoading(),
        );
      },
    );
  }

  Widget _buildPlatformLoading() {
    final width = MediaQuery.of(context).size.width;
    // 1. Verificação PRIORITÁRIA: WEB
    if (width < 850) {
      return SingleChildScrollView(
        child: WidgetProdutoSellerMobile(
          selectedFiltro: selectedFiltro,
          onTapTodos: () => onTapFiltro(1),
          onTapAtivos: () => onTapFiltro(2),
          onTapBaixoEstoque: () => onTapFiltro(3),
          onTapEsgotados: () => onTapFiltro(4),
          onPressedNovoProduto: () => showDialogFunction(),
          onChangedSearch: (value) => onChangeSearch(value),
          onPressedEditar: (item) {
            showDialogFunctionEditar(item);
          },
          lista: listProducts,
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetProdutoSellerWeb(
        selectedFiltro: selectedFiltro,
        onTapTodos: () => onTapFiltro(1),
        onTapAtivos: () => onTapFiltro(2),
        onTapBaixoEstoque: () => onTapFiltro(3),
        onTapEsgotados: () => onTapFiltro(4),
        onPressedNovoProduto: () => showDialogFunction(),
        onChangedSearch: (value) => onChangeSearch(value),
        onPressedEditar: (item) {
          showDialogFunctionEditar(item);
        },
        onPressedExcluir: (item) async {
          await controller.excluirProduto(item.id);
          setState(() {
            listProducts = controller.state.produtos;
          });
        },
        lista: listProducts,
      ),
    );
  }

  void onTapFiltro(int filtro) {
    setState(() {
      selectedFiltro = filtro;
    });
    if (filtro == 1) {
      setState(() {
        listProducts = controller.state.produtos;
      });
    } else if (filtro == 2) {
      setState(() {
        listProducts = controller.state.produtos
            .where((produto) => produto.status == true)
            .toList();
      });
    } else if (filtro == 3) {
      setState(() {
        listProducts = controller.state.produtos
            .where((produto) => produto.stock <= 5 && produto.stock > 0)
            .toList();
      });
    } else if (filtro == 4) {
      setState(() {
        listProducts = controller.state.produtos
            .where((produto) => produto.stock == 0)
            .toList();
      });
    }
  }

  void onChangeSearch(String value) {
    setState(() {
      listProducts = controller.state.produtos
          .where(
            (produto) =>
                produto.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  void showDialogFunction() async {
    limparCampos();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return WidgestShowDialog(
              titleDialog: "Novo Produto",
              titleButton: "Criar Produto",
              width: 300,
              widgets: [
                WidgestComponentsDialog(
                  ativoController: ativoController,
                  categoriaController: categoriaController,
                  categorias:
                      Provider.of<AuthProvider>(
                        context,
                        listen: false,
                      ).categoria ??
                      [],
                  descricaoController: descricaoController,
                  nomeController: nomeController,
                  precoController: precoController,
                  tamanhoController: tamanhoController,
                  unidadeController: unidadeController,
                  estoqueController: estoqueController,
                  width: 300,
                  widthR: 140,
                  widthF: 140,
                  fotoAtual: fotoAtual,
                  onChangedAtivo: (value) {
                    asyncSnapshot(() {
                      ativoController = value;
                    });
                  },
                  onChangedCategoria: (value) {
                    asyncSnapshot(() {
                      // categoriaSeliconada =
                      //     value ?? "";
                      categoriaController = value ?? "";
                    });
                  },
                  fotoSelecionada: fotoSelecionada,
                  onTapImage: () async {
                    final response = await escolherFoto();
                    if (response != null) {
                      asyncSnapshot(() {
                        fotoAtual =
                            ""; // Limpa a foto atual para mostrar a nova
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
                await salvarProduto();
              },
              onPressedClose: () {
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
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

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  Future<void> salvarProduto() async {
    await validarCampos();
    final novoProduto = ProdutoSellerRequest(
      id: 0,
      image: fotoBase64 ?? "",
      nome: nomeController.text,
      descricao: descricaoController.text,
      preco: double.tryParse(precoController.text) ?? 0.0,
      tamanho: tamanhoController.text,
      categoria: categoriaController,
      promocao: produtoPromocao,
      estoque: int.tryParse(estoqueController.text) ?? 0,
      precoPromocao: double.tryParse(precoPromocional.text) ?? 0.0,
      status: ativoController,
    );
    await controller.addProducts(novoProduto);
    setState(() {
      listProducts = controller.state.produtos;
    });
    Navigator.pop(context);
  }

  void limparCampos() {
    ativoController = true;
    categoriaController = "";
    descricaoController.clear();
    nomeController.clear();
    tamanhoController.clear();
    precoController.clear();
    unidadeController.clear();
    precoPromocional.clear();
    estoqueController.clear();
    fotoSelecionada = null;
    fotoBase64 = null;
    fotoAtual = "";
  }

  void showDialogFunctionEditar(ProdutoSellerResponde item) async {
    categoriaController = Provider.of<AuthProvider>(context, listen: false)
        .categoria!
        .firstWhere((categoria) => categoria.id == item.category)
        .descricao;

    ativoController = item.status;
    produtoPromocao = item.promocao;
    precoPromocional.text = item.precoPromocional.toString();
    estoqueController.text = item.stock.toString();
    //  unidadeController.text = item.tamanho;
    tamanhoController.text = item.tamanho;
    precoController.text = item.price.toString();
    descricaoController.text = item.description;
    nomeController.text = item.name;
    fotoAtual = "http://172.16.251.22:9090/api/uploads/${item.imageName}";
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return WidgestShowDialog(
              titleDialog: "Editar Produto",
              titleButton: "Salvar Alterações",
              width: 300,
              widgets: [
                WidgestComponentsDialog(
                  ativoController: ativoController,
                  categoriaController: categoriaController,
                  categorias:
                      Provider.of<AuthProvider>(
                        context,
                        listen: false,
                      ).categoria ??
                      [],
                  descricaoController: descricaoController,
                  nomeController: nomeController,
                  precoController: precoController,
                  tamanhoController: tamanhoController,
                  unidadeController: unidadeController,
                  estoqueController: estoqueController,
                  width: 300,
                  widthR: 140,
                  widthF: 140,
                  fotoAtual: fotoAtual,
                  onChangedAtivo: (value) {
                    asyncSnapshot(() {
                      ativoController = value;
                    });
                  },
                  onChangedCategoria: (value) {
                    asyncSnapshot(() {
                      // categoriaSeliconada =
                      //     value ?? "";
                      categoriaController = value ?? "";
                    });
                  },
                  fotoSelecionada: fotoSelecionada,
                  onTapImage: () async {
                    final response = await escolherFoto();
                    if (response != null) {
                      asyncSnapshot(() {
                        fotoAtual =
                            ""; // Limpa a foto atual para mostrar a nova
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
                await salvarAlteracoes(item.id);
              },
              onPressedClose: () {
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  Future<void> salvarAlteracoes(int id) async {
    await validarCampos();
    final novoProduto = ProdutoSellerRequest(
      id: id,
      image: (fotoAtual == "") ? (fotoBase64 ?? "") : "",
      nome: nomeController.text,
      descricao: descricaoController.text,
      preco: double.tryParse(precoController.text) ?? 0.0,
      tamanho: tamanhoController.text,
      categoria: categoriaController,
      promocao: produtoPromocao,
      estoque: int.tryParse(estoqueController.text) ?? 0,
      precoPromocao: double.tryParse(precoPromocional.text) ?? 0.0,
      status: ativoController,
    );

    await controller.salvarlteracoes(novoProduto);
    setState(() {
      listProducts = controller.state.produtos;
    });
    Navigator.pop(context);
  }

  Future<void> validarCampos() async {
    // 1. Validar Nome e Descrição
    if (nomeController.text.trim().isEmpty) {
      showError("O nome do produto é obrigatório.", _getAlignment());
      return;
    }

    if (descricaoController.text.trim().isEmpty) {
      showError("A descrição do produto é obrigatória.", _getAlignment());
      return;
    }

    // 2. Validar Preço (impede enviar 0.0 se for obrigatório)
    double? precoParsed = double.tryParse(
      precoController.text.replaceAll(',', '.'),
    );
    if (precoParsed == null || precoParsed <= 0) {
      showError("Insira um preço válido maior que zero.", _getAlignment());
      return;
    }

    // 3. Validar Categoria
    if (categoriaController == "") {
      showError("Selecione uma categoria para o produto.", _getAlignment());
      return;
    }
  }
}
