import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/ui/base/base_state.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_adicionar.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_controller.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_state.dart';
import 'package:provider/provider.dart';

class ModalidadePage extends StatefulWidget {
  const ModalidadePage({super.key});

  @override
  State<ModalidadePage> createState() => _ModalidadePageState();
}

class _ModalidadePageState
    extends BaseState<ModalidadePage, ModalidadeController> {
  List<Map<String, dynamic>> modalidades = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() async {
        modalidades = await controller.buscarModalidade();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modalidades')),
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
              children: [
                const SizedBox(height: 24),
                Expanded(
                  child: ListView.builder(
                    itemCount: modalidades.length,
                    itemBuilder: (context, index) {
                      Map<String, dynamic> modalidade = modalidades[index];
                      return Center(
                        child: SizedBox(
                          width: context.percentWidth(0.35),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Nome Modalidade: ${modalidade['nome']}',
                                    style: context.cusotomFontes.black.copyWith(
                                      color: ColorsConstants.letrasColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    'Total de produtos: ${modalidade['totalProdutos']}',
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
          value: Provider.of<ModalidadeController>(context, listen: false),
          child: ModalidadeAdicionar(),
        ),
      ),
    );
    setState(() async {
      modalidades = await controller.buscarModalidade();
    });
  }
}
