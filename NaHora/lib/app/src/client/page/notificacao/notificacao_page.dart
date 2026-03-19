// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/client/models/notificacao_model.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_controller.dart';
import 'package:nahora/app/src/client/page/notificacao/notificacao_state.dart';

class NotificacaoPage extends StatefulWidget {
  const NotificacaoPage({super.key});

  @override
  State<NotificacaoPage> createState() => _NotificacaoPageState();
}

class _NotificacaoPageState
    extends BaseState<NotificacaoPage, NotificacaoController> {
  String _value = "todos";
  List<NotificacaoModel>? notificacaoModel = [];
  @override
  void onReady() async {
    super.onReady();
    await controller.buscarNotificacoes();
    filtrarNotificacao("todos");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notificações')),
      body: BlocConsumer<NotificacaoController, NotificacaoState>(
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
          return RefreshIndicator(
            onRefresh: () async {
              await controller.buscarNotificacoes();
              filtrarNotificacao(_value);
            },
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // CupertinoSlidingSegmentedControl<String>(
                  //   groupValue: _value,
                  //   proportionalWidth: true,
                  //   thumbColor: ColorsConstants.focusColor,

                  //   children: {
                  //     "todos": Padding(
                  //       padding: const EdgeInsets.symmetric(horizontal: 16),
                  //       child: Text(
                  //         "Todas as notificações",
                  //         style: TextStyle(color: ColorsConstants.primaryColor),
                  //       ),
                  //     ),
                  //     "nova": Padding(
                  //       padding: EdgeInsets.symmetric(horizontal: 16),
                  //       child: Text(
                  //         "Novas notificação",
                  //         style: TextStyle(color: ColorsConstants.primaryColor),
                  //       ),
                  //     ),
                  //   },
                  //   onValueChanged: (value) async {
                  //     if (value != null) {
                  //       if (value == "nova") {
                  //         await controller.visualizarNotificacoes();
                  //       } else {
                  //         await controller.refresh();
                  //       }
                  //       setState(() {
                  //         _value = value;
                  //       });
                  //       filtrarNotificacao(value);
                  //     }
                  //   },
                  // ),
                  // const SizedBox(height: 24),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.notificacoes!.length,
                      itemBuilder: (context, index) {
                        NotificacaoModel notificacaoModel =
                            state.notificacoes![index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Código do pedido: ${numeroMascarado(notificacaoModel.pedidoId)}",
                                        style: context.cusotomFontes.textBold
                                            .copyWith(fontSize: 16),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: ColorsConstants.cardColor,
                                          ),
                                          color:
                                              notificacaoModel.status ==
                                                  "Finalizado"
                                              ? ColorsConstants.appBarVeganColor
                                                    .withOpacity(0.5)
                                              : notificacaoModel.status ==
                                                    "Caminho"
                                              ? ColorsConstants.buttonColor
                                                    .withOpacity(0.5)
                                              : notificacaoModel.status ==
                                                    "Preparo"
                                              ? ColorsConstants.cardColor
                                                    .withOpacity(0.5)
                                              : ColorsConstants.appBarColor
                                                    .withOpacity(0.5),
                                        ),
                                        child: Text(
                                          notificacaoModel.status ?? "",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ],
                                  ),

                                  Align(
                                    child: Visibility(
                                      visible:
                                          notificacaoModel.visualizado == false,
                                      child: CircleAvatar(
                                        radius: 15,
                                        child: Icon(Icons.new_releases),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(notificacaoModel.notificacao ?? ""),
                              Divider(radius: BorderRadius.circular(12)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String numeroMascarado(int? pedidoNumero) {
    final numeroStr = pedidoNumero.toString();

    if (numeroStr.length <= 4) return numeroStr;

    final primeiros = numeroStr.substring(0, 4);
    final restoMascarado = '*' * (numeroStr.length - 4);

    return '$primeiros$restoMascarado';
  }

  void filtrarNotificacao(String value) {
    // if (value == "todos") {
    //   setState(() {
    //     notificacaoModel = controller.state.notificacoes;
    //   });
    // } else {
    //   setState(() {
    //     notificacaoModel = controller.state.notificacoes
    //         ?.where((notificacao) => notificacao.visualizado == false)
    //         .toList();
    //   });
    // }
    setState(() {
      notificacaoModel = controller.state.notificacoes;
    });
  }
}
