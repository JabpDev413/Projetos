// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_controller.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_state.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_mobile.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_web.dart';
import 'package:nahora/app/src/provider/web_socket_chanel_provider.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState
    extends BaseState<DashboardPage, DashboardController> {
  late StreamSubscription _subscription;
  List<AdmPedidos> sugestaoList = [];

  String textoBusca = ""; // Variável global da página para o filtro

  @override
  void onReady() {
    super.onReady();
    controller.listarPedidos();

    final socketProvider = Provider.of<WebSocketChanelProvider>(
      context,
      listen: false,
    );
    _subscription = socketProvider.atualizarDashboardStream.listen((_) {
      controller.listarPedidos();
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final socketProvider = Provider.of<WebSocketChanelProvider>(
      context,
      listen: false,
    );
    _subscription = socketProvider.atualizarDashboardStream.listen((_) {
      controller.listarPedidos();
    });
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 800;

        return Scaffold(
          body: BlocConsumer<DashboardController, DashboardState>(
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
              List<AdmPedidos>? pedidosPendente = state.pedidos!
                  .firstWhere(
                    (pendente) => pendente.status == "Pendente",
                    orElse: () => AdmPedidosModel(pedidos: []),
                  )
                  .pedidos;
              List<AdmPedidos>? pedidosCaminho = state.pedidos!
                  .firstWhere(
                    (caminho) => caminho.status == "Caminho",
                    orElse: () => AdmPedidosModel(pedidos: []),
                  )
                  .pedidos;
              List<AdmPedidos>? pedidosPreparo = state.pedidos!
                  .where(
                    (grupo) =>
                        grupo.status == "Preparo" || grupo.status == "Pronto",
                  ) // Pega todos os grupos que batem
                  .expand(
                    (grupo) => grupo.pedidos ?? <AdmPedidos>[],
                  ) // Junta as listas de pedidos de todos os grupos encontrados
                  .toList();

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Dashboard de Pedidos",
                        style: context.cusotomFontes.textExtraBold.copyWith(
                          color: ColorsConstants.primaryColor,
                          fontSize: 24,
                        ),
                      ),
                      Text(
                        "Gerenciamento dos pedidos em tempo real",
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: ColorsConstants.primaryColor.withOpacity(0.5),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: 250,
                        // isMobile
                        //     ? context.percentWidth(0.55)
                        //     : context.percentWidth(0.3),
                        height: 50,
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: "Buscar pedido...",
                            hintText: "Ex: 1209...",
                            labelStyle: TextStyle(
                              color: ColorsConstants.primaryColor,
                            ),
                            prefixIcon: Icon(Icons.search),
                          ),
                          cursorHeight: 15,
                          onChanged: (value) {
                            setState(() {
                              textoBusca = value;
                            });
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 30),
                        child: isMobile
                            ? SingleChildScrollView(
                                //! mobile ////////////////////////////////////////////
                                child: AdmMobile(pedidos: AdmPedidos()),
                              )
                            //! web ////////////////////////////////////////////
                            : AdmWeb(
                                pedidosPendente: pedidosPendente,
                                pedidosCaminho: pedidosCaminho,
                                pedidosPreparo: pedidosPreparo,
                                controller: controller,
                                textBusca: textoBusca,
                              ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void filtrarPedidoSugestao(String value) {
    if (value.isEmpty) {
      setState(() {
        sugestaoList = [];
      });
    } else {
      setState(() {
        List<AdmPedidosModel> todosGrupos = controller.state.pedidos ?? [];
        List<AdmPedidos> pedidosGlobal = todosGrupos
            .expand((grupo) => grupo.pedidos ?? <AdmPedidos>[])
            .toList();
        sugestaoList = pedidosGlobal.where((p) {
          return p.pedidoNumero.toString().contains(value);
        }).toList();
      });
    }
  }
}
