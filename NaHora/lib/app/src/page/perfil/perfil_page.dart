import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/models/usuario_model.dart';
import 'package:nahora/app/src/page/perfil/perfil_controller.dart';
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
              onPressedEditar: () {},
              telefoneUsuario: usuarioModel.telefone,
              child: Text(getNome()),
            ),
            SizedBox(
              width: context.percentWidth(1),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorsConstants.appBarMeatColor.withOpacity(
                    0.4,
                  ),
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
}
