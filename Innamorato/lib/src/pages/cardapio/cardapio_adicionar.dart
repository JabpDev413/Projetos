import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_controller.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_state.dart';

class CardapioAdicionar extends StatefulWidget {
  const CardapioAdicionar({super.key});

  @override
  State<CardapioAdicionar> createState() => _CardapioAdicionarState();
}

class _CardapioAdicionarState
    extends BaseState<CardapioAdicionar, CardapioController> {
  final nomeController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Cardapio')),
      body: BlocConsumer<CardapioController, CardapioState>(
        listener: (context, state) async {
          switch (state) {
            case CardapioLoading():
              showLoader();
              break;

            case CardapioLoaded():
              showLoader();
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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: context.percentWidth(0.3),
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Nome do cardapio'),
                    cursorHeight: 15,
                    controller: nomeController,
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
                      controller.registrarCardapio(nomeController.text);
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
