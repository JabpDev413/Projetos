import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/router/rotas.dart';
import 'package:innamoratoapp/core/ui/base/base_state.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';
import 'package:innamoratoapp/src/pages/register/registrar_controller.dart';
import 'package:innamoratoapp/src/pages/register/registrar_state.dart';
import 'package:innamoratoapp/src/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class RegistrarPage extends StatefulWidget {
  const RegistrarPage({super.key});

  @override
  State<RegistrarPage> createState() => _RegistrarPageState();
}

class _RegistrarPageState
    extends BaseState<RegistrarPage, RegistrarController> {
  final nomeController = TextEditingController();
  @override
  void initState() {
    super.initState();
    nomeController.text = "";
  }

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adicionar Mesa')),
      body: BlocConsumer<RegistrarController, RegistrarState>(
        listener: (context, state) async {
          switch (state) {
            case RegistrarLoading():
              showLoader();
              break;

            case RegistrarLoaded():
              showLoader();
              break;

            case RegistrarFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case RegistrarSuccess():
              hideLoader();
              Navigator.of(context).pushReplacementNamed(Rotas.home);
              showSuccess('Cadastro realizado com sucesso');

              break;

            case RegistrarInitial():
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
                  width: context.percentWidth(0.7),
                  height: 50,
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Numero da mesa',
                      hintText: 'Exemplo: Mesa01',
                      hintStyle: TextStyle(color: ColorsConstants.primaryColor),
                    ),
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
                  width: context.percentWidth(0.7),
                  child: TextButton(
                    onPressed: () async {
                      final resonse = await controller.salvarMesa(
                        nomeController.text,
                      );
                      if (resonse.token != "" && resonse.mesa != "") {
                        log('entrou');
                        if (!mounted) return;
                        Provider.of<AuthProvider>(
                          // ignore: use_build_context_synchronously
                          context,
                          listen: false,
                        ).salvarToken(resonse.token ?? "", resonse.mesa ?? "");
                      }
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
