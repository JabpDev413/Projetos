// ignore_for_file: deprecated_member_use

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

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState
    extends BaseState<DashboardPage, DashboardController> {
  @override
  void onReady() {
    super.onReady();
    controller.listarPedidos();
  }

  @override
  Widget build(BuildContext context) {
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
}
