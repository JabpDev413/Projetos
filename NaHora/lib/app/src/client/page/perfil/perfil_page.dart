// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_controller.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/widgets/custom_card_perfil.dart';
import 'package:provider/provider.dart';

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends BaseState<PerfilPage, PerfilController> {
  UsuarioModel usuarioModel = UsuarioModel();
  bool isEdit = false;
  final nomeController = TextEditingController();
  final enderecoController = TextEditingController();
  final telefoneController = TextEditingController();

  final nomeFocus = FocusNode();
  final enderecoFocus = FocusNode();
  final telefoneFocus = FocusNode();

  @override
  void dispose() {
    nomeController.dispose();
    enderecoController.dispose();
    telefoneController.dispose();
    nomeFocus.dispose();
    enderecoFocus.dispose();
    telefoneFocus.dispose();
    super.dispose();
  }

  @override
  void onReady() {
    super.onReady();
    setState(() {
      usuarioModel = Provider.of<AuthProvider>(
        context,
        listen: false,
      ).usuarioModel;
    });
  }

  @override
  Widget build(BuildContext context) {
    log(usuarioModel.toJson());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            CustomCardPerfil(
              emailUsuario: usuarioModel.email,
              enderecoUsuario: usuarioModel.endereco,
              nomeUsuario: usuarioModel.nome,
              onPressedEditar: () {
                setState(() {
                  isEdit = true;
                  nomeController.text = usuarioModel.nome ?? "";
                  enderecoController.text = usuarioModel.endereco ?? "";
                  telefoneController.text = usuarioModel.telefone ?? "";
                });
              },
              telefoneUsuario: usuarioModel.telefone,
              child: Text(getNome()),
            ),
            Visibility(
              visible: isEdit,
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(labelText: "Nome"),
                    controller: nomeController,
                    focusNode: nomeFocus,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        enderecoFocus.requestFocus();
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    decoration: InputDecoration(labelText: "Endereço"),
                    controller: enderecoController,
                    focusNode: enderecoFocus,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        telefoneFocus.requestFocus();
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    decoration: InputDecoration(labelText: "Telefone"),
                    controller: telefoneController,
                    focusNode: telefoneFocus,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.none,
                    onSubmitted: (value) {
                      if (value.isEmpty) {
                        telefoneFocus.requestFocus();
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: context.percentWidth(1),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsConstants.buttonColor
                            .withOpacity(0.4),
                      ),
                      onPressed: () async {
                        await editarInformacoesUsuario();
                      },
                      child: Text(
                        "Salvar",
                        style: context.cusotomFontes.textBoldItalic.copyWith(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Visibility(
              visible: isEdit == false,
              child: SizedBox(
                width: context.percentWidth(1),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsConstants.appBarMeatColor
                        .withOpacity(0.4),
                  ),
                  onPressed: () {
                    Provider.of<AuthProvider>(context, listen: false).logout();
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(Rotas.login, (route) => false);
                  },
                  child: Text(
                    "Sair",
                    style: context.cusotomFontes.textBoldItalic.copyWith(
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String getNome() {
    if (usuarioModel.nome!.isEmpty) {
      return "";
    }
    String nomefinal = "";
    List<String> nomes = usuarioModel.nome!.split(" ");
    if (nomes.length > 1) {
      nomefinal = '${nomes[0][0]}${nomes[nomes.length - 1][0]}';
    } else {
      try {
        nomefinal = nomes[0].substring(0, 2);
      } catch (e) {
        nomefinal = usuarioModel.nome!;
      }
    }
    return nomefinal;
  }

  Future<void> editarInformacoesUsuario() async {
    final response = await controller.editarInformacoesUsuario(
      nomeController.text,
      enderecoController.text,
      telefoneController.text,
    );
    if (response.isNotEmpty) {
      UsuarioModel usuarioModel = UsuarioModel(
        id: response['id'],
        nome: response['nome'],
        endereco: response['endereco'],
        email: response['email'],
      );
      // ignore: use_build_context_synchronously
      String token = Provider.of<AuthProvider>(context, listen: false).token;
      await Provider.of<AuthProvider>(
        // ignore: use_build_context_synchronously
        context,
        listen: false,
      ).salvarToken(token, usuarioModel);
      setState(() {
        isEdit = false;
      });
    } else {
      showError('Falha ao editar informações');
      return;
    }
  }
}
