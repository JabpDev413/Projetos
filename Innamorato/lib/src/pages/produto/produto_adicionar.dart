import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/models/response/response_cardapio_produto.dart';
import 'package:innamorato/src/pages/produto/produto_controller.dart';
import 'package:innamorato/src/pages/produto/produto_state.dart';

class ProdutoAdicionar extends StatefulWidget {
  const ProdutoAdicionar({super.key});

  @override
  State<ProdutoAdicionar> createState() => _ProdutoAdicionarState();
}

class _ProdutoAdicionarState
    extends BaseState<ProdutoAdicionar, ProdutoController> {
  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final precoController = TextEditingController();
  final nomeFocus = FocusNode();
  final descricaoFocus = FocusNode();
  final precoFocus = FocusNode();
  int idCardapio = 0;
  int idModalidade = 0;
  List<Map<String, dynamic>> cardapio = [];
  List<Map<String, dynamic>> modalidade = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() async {
        cardapio = await controller.buscarCardapio();
        modalidade = await controller.buscarModalidade();
      });
    });
  }

  @override
  void dispose() {
    nomeController.dispose();
    descricaoController.dispose();
    precoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Produto')),
      body: BlocConsumer<ProdutoController, ProdutoState>(
        listener: (context, state) async {
          switch (state) {
            case ProdutoLoading():
              showLoader();
              break;

            case ProdutoLoaded():
              hideLoader();
              break;

            case ProdutoFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case ProdutoSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case ProdutoInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: context.percentWidth(0.31),
                  height: 60,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ColorsConstants.telaColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonFormField2<String>(
                    // focusNode: nmDentistaFocus,
                    // value: nmDentistaController.text.isEmpty
                    //     ? null
                    //     : nmDentistaController.text,
                    decoration: InputDecoration(
                      hintText: "Informe o cardapio",

                      hintStyle: TextStyle(color: ColorsConstants.letrasColor),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          // color: !isDark
                          //     ? ColorsConstants.letrasColor
                          //     : ColorsConstants.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: ColorsConstants.letrasColor,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                    ),
                    isExpanded: true,
                    iconStyleData: IconStyleData(
                      icon: Icon(
                        Icons.arrow_drop_down_circle_outlined,
                        color: ColorsConstants.letrasColor,
                      ),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      direction: DropdownDirection
                          .textDirection, // 👈 força abrir para baixo
                      maxHeight: 300,
                      offset: const Offset(
                        0,
                        8,
                      ), // pequeno espaçamento abaixo do campo
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        // color: !isDark
                        //     ? ColorsConstants.letrasColor
                        //     : ColorsConstants.primaryColor,
                        boxShadow: [
                          BoxShadow(
                            // color: !isDark
                            //     ? ColorsConstants.letrasColor
                            //     : ColorsConstants.primaryColor,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    items: cardapio.map((categoria) {
                      return DropdownMenuItem<String>(
                        value: categoria['nome'],
                        child: Text(
                          categoria['nome'] ?? '',
                          style: context.cusotomFontes.regular.copyWith(
                            fontSize: 16,
                            color: ColorsConstants.letrasColor,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value!.isNotEmpty) {
                        cardapio
                            .where(
                              (categoria) =>
                                  categoria['nome'] == value.toString(),
                            )
                            .forEach((categoria) {
                              setState(() {
                                idCardapio = categoria['id'];
                              });
                            });
                      }
                    },
                  ),
                ),

                Container(
                  width: context.percentWidth(0.31),
                  height: 60,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ColorsConstants.telaColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonFormField2<String>(
                    // focusNode: nmDentistaFocus,
                    // value: nmDentistaController.text.isEmpty
                    //     ? null
                    //     : nmDentistaController.text,
                    decoration: InputDecoration(
                      hintText: "Informe a modalidade",

                      hintStyle: TextStyle(color: ColorsConstants.letrasColor),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          // color: !isDark
                          //     ? ColorsConstants.letrasColor
                          //     : ColorsConstants.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: ColorsConstants.letrasColor,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                    ),
                    isExpanded: true,
                    iconStyleData: IconStyleData(
                      icon: Icon(
                        Icons.arrow_drop_down_circle_outlined,
                        color: ColorsConstants.letrasColor,
                      ),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      direction: DropdownDirection
                          .textDirection, // 👈 força abrir para baixo
                      maxHeight: 300,
                      offset: const Offset(
                        0,
                        8,
                      ), // pequeno espaçamento abaixo do campo
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        // color: !isDark
                        //     ? ColorsConstants.letrasColor
                        //     : ColorsConstants.primaryColor,
                        boxShadow: [
                          BoxShadow(
                            // color: !isDark
                            //     ? ColorsConstants.letrasColor
                            //     : ColorsConstants.primaryColor,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                    items: modalidade.map((modalid) {
                      return DropdownMenuItem<String>(
                        value: modalid['nome'],
                        child: Text(
                          modalid['nome'] ?? '',
                          style: context.cusotomFontes.regular.copyWith(
                            fontSize: 16,
                            color: ColorsConstants.letrasColor,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value!.isNotEmpty) {
                        modalidade
                            .where(
                              (categoria) =>
                                  categoria['nome'] == value.toString(),
                            )
                            .forEach((categoria) {
                              setState(() {
                                idModalidade = categoria['id'];
                              });
                            });
                      }
                    },
                  ),
                ),

                const SizedBox(height: 8),
                SizedBox(
                  width: context.percentWidth(0.29),
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Nome do produto'),
                    cursorHeight: 15,
                    controller: nomeController,
                    focusNode: nomeFocus,
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        precoFocus.requestFocus();
                      } else {
                        nomeFocus.requestFocus();
                      }
                    },
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: context.percentWidth(0.29),
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Preço do produto'),
                    cursorHeight: 15,
                    controller: precoController,
                    focusNode: precoFocus,
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        descricaoFocus.requestFocus();
                      } else {
                        precoFocus.requestFocus();
                      }
                    },
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: context.percentWidth(0.29),
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Descrição do produto',
                    ),
                    cursorHeight: 15,
                    controller: descricaoController,
                    focusNode: descricaoFocus,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorsConstants.azulColor),
                    borderRadius: BorderRadius.circular(12),
                    color: ColorsConstants.secundaryColor,
                  ),

                  child: TextButton(
                    onPressed: () {
                      num preco =
                          num.tryParse(
                            precoController.text.replaceAll(',', '.'),
                          ) ??
                          0.0;

                      ResponseCardapioProduto cardapioProduto =
                          ResponseCardapioProduto(
                            idCardapio: idCardapio,
                            idModalidade: idModalidade,
                            descricao: descricaoController.text,
                            nome: nomeController.text,
                            preco: preco,
                            ativo: true,
                            foto: "",
                          );
                      controller.registrarProduto(cardapioProduto);
                    },
                    child: Text('Adicionar'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
