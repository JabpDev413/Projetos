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
  List<AdmPedidosModel> pedidosPendentes = [];
  List<AdmPedidosModel> pedidosPreparo = [];
  List<AdmPedidosModel> pedidosCaminho = [];
  @override
  void onReady() async {
    super.onReady();
    await controller.listarPedidos();
    filtrarPedidos();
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
                                pedidosCaminho: pedidosPendentes,
                                pedidosPendentes: pedidosPreparo,
                                pedidosPreparo: pedidosCaminho,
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

  void filtrarPedidos() {
    setState(() {
      pedidosPendentes = controller.state.pedidos!
          .where((pedidos) => pedidos.status == "Pendente")
          .toList();
      pedidosPreparo = controller.state.pedidos!
          .where(
            (pedidos) =>
                pedidos.status == "Preparo" || pedidos.status == "Pronto",
          )
          .toList();
      pedidosCaminho = controller.state.pedidos!
          .where((pedidos) => pedidos.status == "Caminho")
          .toList();
    });
  }
}


// if (_value == "todos") {
//       setState(() {
//         pedidosModel = controller.state.pedidos;
//       });
//     } else if (_value == "andamento") {
//       setState(() {
//         pedidosModel = controller.state.pedidos
//             ?.where(
//               (pedido) =>
//                   pedido.pedidoStatus == "Caminho" ||
//                   pedido.pedidoStatus == "Preparo" ||
//                   pedido.pedidoStatus == "Pendente",
//             )
//             .toList();
//       });
//     } else if (_value == "finalizados") {
//       setState(() {
//         pedidosModel = controller.state.pedidos
//             ?.where(
//               (pedido) =>
//                   pedido.pedidoStatus == "Finalizado" ||
//                   pedido.pedidoStatus == "Cancelado",
//             )
//             .toList();
//       });
//     }