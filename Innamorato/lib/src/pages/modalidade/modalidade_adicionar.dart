import 'dart:developer';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_controller.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_state.dart';

class ModalidadeAdicionar extends StatefulWidget {
  const ModalidadeAdicionar({super.key});

  @override
  State<ModalidadeAdicionar> createState() => _ModalidadeAdicionarState();
}

class _ModalidadeAdicionarState
    extends BaseState<ModalidadeAdicionar, ModalidadeController> {
  final nomeController = TextEditingController();
  int idCardapio = 0;
  List<Map<String, dynamic>> cardapio = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() async {
        cardapio = await controller.buscarCardapio();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Modalidade')),
      body: BlocConsumer<ModalidadeController, ModalidadeState>(
        listener: (context, state) async {
          switch (state) {
            case ModalidadeLoading():
              showLoader();
              break;

            case ModalidadeLoaded():
              hideLoader();
              break;

            case ModalidadeFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case ModalidadeSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case ModalidadeInitial():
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
                    decoration: InputDecoration(
                      labelText: 'Nome da modalidade',
                    ),
                    cursorHeight: 15,
                    controller: nomeController,
                  ),
                ),
                const SizedBox(height: 14),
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
                      hintText: "Informe a categoria",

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

                      log(idCardapio.toString());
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
                      controller.registrarModalidade(
                        nomeController.text,
                        idCardapio,
                      );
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
