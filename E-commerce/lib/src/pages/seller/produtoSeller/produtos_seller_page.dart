// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';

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
            showSuccess("Produto criado com sucesso!", _getAlignment());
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
        return _buildPlatformLoading();
      },
    );
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetProdutoSellerWeb(
        selectedFiltro: selectedFiltro,
        onTapTodos: () => onTapFiltro(1),
        onTapAtivos: () => onTapFiltro(2),
        onTapBaixoEstoque: () => onTapFiltro(3),
        onTapEsgotados: () => onTapFiltro(4),
        onPressedNovoProduto: () => showDialogFunction(),

        lista: listProducts,
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetProdutoSellerMobile(
      selectedFiltro: selectedFiltro,
      onTapTodos: () => onTapFiltro(1),
      onTapAtivos: () => onTapFiltro(2),
      onTapBaixoEstoque: () => onTapFiltro(3),
      onTapEsgotados: () => onTapFiltro(4),
      onPressedNovoProduto: () => showDialogFunction(),
      lista: listProducts,
    );
  }

  void onTapFiltro(int filtro) {
    setState(() {
      selectedFiltro = filtro;
    });
  }

  void showDialogFunction() async {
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
    // Aqui você pode usar os valores dos controladores para criar um objeto de produto
    // e chamar o método do controller para salvar o produto.
    // Exemplo:
    final novoProduto = ProdutoSellerRequest(
      image: fotoBase64 ?? "",
      nome: nomeController.text,
      descricao: descricaoController.text,
      preco: double.tryParse(precoController.text) ?? 0.0,
      tamanho: tamanhoController.text,
      categoria: categoriaController,
      promocao: produtoPromocao,
      estoque: int.tryParse(estoqueController.text) ?? 0,
      precoPromoca: double.tryParse(precoPromocional.text) ?? 0.0,
    );
    await controller.addProducts(novoProduto);
    setState(() {
      listProducts = controller.state.produtos;
    });
    Navigator.pop(context);
  }
}
