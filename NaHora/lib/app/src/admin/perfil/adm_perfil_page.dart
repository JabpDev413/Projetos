// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_controller.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_state.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:provider/provider.dart';

class AdmPerfilPage extends StatefulWidget {
  const AdmPerfilPage({super.key});

  @override
  State<AdmPerfilPage> createState() => _AdmPerfilPageState();
}

class _AdmPerfilPageState
    extends BaseState<AdmPerfilPage, AdmPerfilController> {
  UsuarioModel usuarioModel = UsuarioModel();
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  @override
  void initState() {
    super.initState();
    usuarioModel = Provider.of<AdmProvider>(
      context,
      listen: false,
    ).usuarioModel;
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    senhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    nomeController.text = usuarioModel.nome ?? "";
    emailController.text = usuarioModel.email ?? "";
    return LayoutBuilder(
      builder: (context, c) {
        bool isMobile = c.maxWidth < 1000;
        return Scaffold(
          body: BlocConsumer<AdmPerfilController, AdmPerfilState>(
            listener: (context, state) {
              state.status.matchAny(
                any: hideLoader,
                loading: showLoader,
                loaded: hideLoader,
                refresh: hideLoader,
                success: hideLoader,
                failure: () {
                  showError(state.errorMessage ?? 'INTERNAL_ERROR');
                  hideLoader();
                },
              );
            },
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: isMobile == false
                          ? context.percentWidth(0.3)
                          : context.percentWidth(0.4),
                      child: Text(
                        "Perfil do Administrador",
                        style: context.cusotomFontes.textExtraBold.copyWith(
                          fontSize: 24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 34),
                  Center(
                    child: Container(
                      height: context.percentHeight(0.5),
                      width: isMobile == false
                          ? context.percentWidth(0.3)
                          : context.percentWidth(0.4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: ColorsConstants.primaryColor.withOpacity(0.3),
                        ),
                        color: ColorsConstants.black.withOpacity(0.9),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  child: Text(
                                    getNome(),
                                    style: TextStyle(fontSize: 24),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      usuarioModel.nome ?? "",
                                      style: context.cusotomFontes.textBold
                                          .copyWith(fontSize: 18),
                                    ),
                                    Text(
                                      usuarioModel.email ?? "",
                                      style: context.cusotomFontes.textRegular
                                          .copyWith(
                                            fontSize: 14,
                                            color: ColorsConstants.primaryColor
                                                .withOpacity(0.4),
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: TextField(
                                decoration: InputDecoration(labelText: "Nome"),
                                controller: nomeController,
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: TextField(
                                decoration: InputDecoration(
                                  labelText: "E-mail",
                                ),
                                controller: emailController,
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: TextField(
                                decoration: InputDecoration(
                                  labelText: "Deixe em branco para manter",
                                ),
                                controller: senhaController,
                              ),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: context.percentWidth(0.8),
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStateProperty.all(
                                    ColorsConstants.laranja,
                                  ),
                                ),
                                onPressed: () async {
                                  final response = await controller
                                      .editarInformacoes(
                                        nomeController.text,
                                        senhaController.text,
                                      );
                                  if (response.email!.isNotEmpty) {
                                    Provider.of<AdmProvider>(
                                      context,
                                      listen: false,
                                    ).salvarToken(
                                      Provider.of<AdmProvider>(
                                        context,
                                        listen: false,
                                      ).token,
                                      response,
                                    );
                                  }
                                },
                                child: Text(
                                  "Salvar Alterações",
                                  style: context.cusotomFontes.textBold
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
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
