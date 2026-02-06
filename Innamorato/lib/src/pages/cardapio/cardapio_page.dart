import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_adicionar.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_controller.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_state.dart';
import 'package:provider/provider.dart';

class CardapioPage extends StatefulWidget {
  const CardapioPage({super.key});

  @override
  State<CardapioPage> createState() => _CardapioPageState();
}

class _CardapioPageState extends BaseState<CardapioPage, CardapioController> {
  List<Map<String, dynamic>> cardapios = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() async {
        cardapios = await controller.buscarCardapio();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cardapio')),
      body: BlocConsumer<CardapioController, CardapioState>(
        listener: (context, state) async {
          switch (state) {
            case CardapioLoading():
              showLoader();
              break;

            case CardapioLoaded():
              hideLoader();
              break;

            case CardapioFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case CardapioSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case CardapioInitial():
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
                    itemCount: cardapios.length,
                    itemBuilder: (context, index) {
                      Map<String, dynamic> cardapio = cardapios[index];
                      return Center(
                        child: SizedBox(
                          width: context.percentWidth(0.3),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Nome do cardapio: ${cardapio['nome']}',
                                    style: context.cusotomFontes.black.copyWith(
                                      color: ColorsConstants.letrasColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    'Total de modalidades: ${cardapio['totalModalidade']}',
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color: ColorsConstants.letrasColor,
                                          fontSize: 14,
                                        ),
                                  ),
                                  Text(
                                    'Total de produtos: ${cardapio['totalprodutos']}',
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color: ColorsConstants.letrasColor,
                                          fontSize: 14,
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
                    child: Text('Adicionar novo cardapio'),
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
          value: Provider.of<CardapioController>(context, listen: false),
          child: CardapioAdicionar(),
        ),
      ),
    );
  }
}
