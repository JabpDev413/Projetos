// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/ui/base/base_state.dart';

import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/src/models/categorias_model.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_controller.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/client_criar_pedido_state.dart';
import 'package:servicespro/src/pages/client_pages/criar_pedido/models/cliente_pedido_servico.dart';

class ClientCriarPedidoScreen extends StatefulWidget {
  const ClientCriarPedidoScreen({super.key});

  @override
  State<ClientCriarPedidoScreen> createState() =>
      _ClientCriarPedidoScreenState();
}

class _ClientCriarPedidoScreenState
    extends BaseState<ClientCriarPedidoScreen, ClientCriarPedidoController> {
  List<CategoriasModel> categorias = [];

  int idCategoria = 0;

  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final enderecoController = TextEditingController();

  final nomeFocus = FocusNode();
  final descricaoFocus = FocusNode();
  final enderecoFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscarCategorias();

      setState(() {
        categorias = response;
      });
    });
  }

  @override
  void dispose() {
    nomeController.dispose();
    descricaoController.dispose();
    enderecoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: BlocConsumer<ClientCriarPedidoController, ClientCriarPedidoState>(
        listener: (context, state) async {
          switch (state) {
            case ClientCriarPedidoLoading():
              showLoader();
              break;
            case ClientCriarPedidoLoaded():
              hideLoader();
              break;

            case ClientCriarPedidoFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Problemas de conexão',
              );
              break;

            case ClientCriarPedidoSuccess():
              hideLoader();
              limparCampos();
              showSuccess('Sucesso');
              break;

            case ClientCriarPedidoInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Novo serviço.",
                    style: context.cusotomFontes.black.copyWith(fontSize: 26),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Preencha os campos para realizar sua solicitação.",
                    style: context.cusotomFontes.regular.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Titulo do serviço.",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: context.percentWidth(0.9),
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).colorScheme.surface
                          : ColorsConstants.telaColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      textAlignVertical: TextAlignVertical.center,
                      cursorHeight: 18,
                      decoration: InputDecoration(
                        hintText: 'Ex: Instalação de ar condicionado',
                        border: InputBorder.none,
                      ),
                      controller: nomeController,
                      focusNode: nomeFocus,
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          descricaoFocus.requestFocus();
                        } else {
                          nomeFocus.requestFocus();
                          showInfo("Titulo obrigatorio");
                        }
                      },
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Descrição do serviço requerido.",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: context.percentWidth(0.9),
                    height: 150,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).colorScheme.surface
                          : ColorsConstants.telaColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      maxLines: null, // permite infinitas linhas
                      minLines: 4, // começa com 3 linhas
                      keyboardType: TextInputType.text,
                      textAlignVertical:
                          TextAlignVertical.top, // melhor para multiline
                      cursorHeight: 18,
                      decoration: const InputDecoration(
                        hintText:
                            'Ex: Descreva com detalhes o serviço que está procurando para facilitar para o profissional.',
                        border: InputBorder.none,
                      ),
                      controller: descricaoController,
                      focusNode: descricaoFocus,
                      onSubmitted: (value) {
                        if (value.isEmpty) {
                          descricaoFocus.requestFocus();
                          showInfo("Descrição obrigatoria");
                        } else {
                          descricaoFocus.unfocus();
                        }
                      },
                      textInputAction: TextInputAction.done,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Categoria.",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 400,
                    height: 60,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).colorScheme.surface
                          : ColorsConstants.telaColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonFormField2<String>(
                      // focusNode: nmDentistaFocus,
                      // value: nmDentistaController.text.isEmpty
                      //     ? null
                      //     : nmDentistaController.text,
                      decoration: InputDecoration(
                        hintText: "Informe a categoria",

                        hintStyle: TextStyle(
                          color: !isDark
                              ? ColorsConstants.letrasColor
                              : ColorsConstants.primaryColor,
                        ),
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
                            color: !isDark
                                ? ColorsConstants.letrasColor
                                : ColorsConstants.primaryColor,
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
                          color: !isDark
                              ? ColorsConstants.letrasColor
                              : ColorsConstants.primaryColor,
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
                      items: categorias.map((categoria) {
                        // dentista.id;
                        return DropdownMenuItem<String>(
                          value: categoria.nome,
                          child: Text(
                            categoria.nome ?? '',
                            style: context.cusotomFontes.regular.copyWith(
                              fontSize: 16,
                              color: !isDark
                                  ? ColorsConstants.letrasColor
                                  : ColorsConstants.primaryColor,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          categorias
                              .where(
                                (categoria) =>
                                    categoria.nome == value.toString(),
                              )
                              .forEach((c) {
                                idCategoria = c.id!;
                              });
                        });
                        // FocusScope.of(context).requestFocus(dataFocus);
                      },
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    "Endereço.",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: context.percentWidth(0.9),
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).colorScheme.surface
                          : ColorsConstants.telaColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      textAlignVertical: TextAlignVertical.center,
                      cursorHeight: 18,
                      decoration: InputDecoration(
                        prefixIcon: IconButton(
                          onPressed: null,
                          icon: Icon(Icons.location_on_rounded, size: 25),
                        ),
                        isDense: true,
                        hintText:
                            'Ex: Rua Rui Barbosa, 99 E Bairro Centro, Municipio',
                        border: InputBorder.none,
                      ),
                      controller: enderecoController,
                      focusNode: enderecoFocus,
                      onSubmitted: (value) async {
                        if (value.isNotEmpty) {
                          enderecoFocus.unfocus();
                          await salvarPedidoServico();
                        } else {
                          enderecoFocus.requestFocus();
                          showInfo("Endereço obrigatorio");
                        }
                      },
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: context.percentWidth(1),
                    height: 50,
                    // padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      // color: isDark
                      //     ? Theme.of(context).colorScheme.surface
                      //     : ColorsConstants.primaryColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        await salvarPedidoServico();
                      },
                      child: Text(
                        "Publicar pedido",
                        style: context.cusotomFontes.bold.copyWith(
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> salvarPedidoServico() async {
    if (nomeController.text.isEmpty) {
      showInfo("Titulo obrigatorio.");
      nomeFocus.requestFocus();
      return;
    }
    if (descricaoController.text.isEmpty) {
      showInfo("Descrição obrigatorio.");
      descricaoFocus.requestFocus();
      return;
    }
    if (enderecoController.text.isEmpty) {
      showInfo("Endereço obrigatorio.");
      enderecoFocus.requestFocus();
      return;
    }
    if (idCategoria == 0) {
      showInfo("Categoria obrigatoria.");
      return;
    }
    ClientePedidoServico clientePedidoServico = ClientePedidoServico(
      idCategoria: idCategoria,
      titulo: nomeController.text,
      descricao: descricaoController.text,
      endereco: enderecoController.text,
    );
    await controller.salvarPedidoServico(clientePedidoServico);
  }

  void limparCampos() {
    nomeController.clear();
    descricaoController.clear();
    enderecoController.clear();
    idCategoria = 0;
    nomeFocus.requestFocus();
    nomeFocus.unfocus();
  }
}
