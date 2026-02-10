import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/produto/produto_adicionar.dart';
import 'package:innamorato/src/pages/produto/produto_controller.dart';
import 'package:innamorato/src/pages/produto/produto_state.dart';
import 'package:provider/provider.dart';

class ProdutoPage extends StatefulWidget {
  const ProdutoPage({super.key});

  @override
  State<ProdutoPage> createState() => _ProdutoPageState();
}

class _ProdutoPageState extends BaseState<ProdutoPage, ProdutoController> {
  List<Map<String, dynamic>> produtos = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() async {
        produtos = await controller.buscarProduto();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produtos')),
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
              children: [
                const SizedBox(height: 24),
                Expanded(
                  child: ListView.builder(
                    itemCount: produtos.length,
                    itemBuilder: (context, index) {
                      Map<String, dynamic> produto = produtos[index];
                      return Center(
                        child: SizedBox(
                          width: context.percentWidth(0.6),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Nome Produto: ${produto['nome']}',
                                        style: context.cusotomFontes.black
                                            .copyWith(
                                              color:
                                                  ColorsConstants.letrasColor,
                                              fontSize: 16,
                                            ),
                                      ),
                                      Text(
                                        'Preço: ${produto['preco'].toString().replaceAll('.', ',')}',
                                        style: context.cusotomFontes.medium
                                            .copyWith(
                                              color:
                                                  ColorsConstants.letrasColor,
                                              fontSize: 14,
                                            ),
                                      ),
                                      Visibility(
                                        visible: produto['descricao'] != "",
                                        child: Text(
                                          'Desccrição: ${produto['descricao']}',
                                          style: context.cusotomFontes.medium
                                              .copyWith(
                                                color:
                                                    ColorsConstants.letrasColor,
                                                fontSize: 14,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 150,
                                    height: 30,
                                    child: MergeSemantics(
                                      child: CupertinoListTile(
                                        title: Text(
                                          'Ativo',
                                          style: context.cusotomFontes.medium
                                              .copyWith(
                                                color:
                                                    ColorsConstants.letrasColor,
                                              ),
                                        ),
                                        trailing: CupertinoSwitch(
                                          value: produto['ativo'],
                                          onChanged: (bool value) async {
                                            final response = await controller
                                                .inativarProduto(produto['id']);
                                            if (response) {
                                              setState(() {
                                                produto['ativo'] = value;
                                              });
                                            }
                                          },
                                        ),
                                        // onTap: () async {

                                        // },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorsConstants.azulColor),
                    borderRadius: BorderRadius.circular(12),
                    color: ColorsConstants.secundaryColor,
                  ),
                  child: TextButton(
                    onPressed: () {
                      navegaAdicionarCardapio();
                    },
                    child: Text('Adicionar nova modalidade'),
                  ),
                ),
                const SizedBox(height: 14),
              ],
            ),
          );
        },
      ),
    );
  }

  void navegaAdicionarCardapio() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<ProdutoController>(context, listen: false),
          child: ProdutoAdicionar(),
        ),
      ),
    );
    setState(() async {
      produtos = await controller.buscarProduto();
    });
  }
}
