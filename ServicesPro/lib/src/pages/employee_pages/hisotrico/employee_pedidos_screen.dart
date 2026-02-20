import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_controller.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_state.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/models/employee_pedidos_model.dart';
import 'package:servicespro/src/widgets/employee/pedidos/employee_card_pedidos.dart';
import 'package:servicespro/src/widgets/employee/pedidos/employee_filtro_pedidos.dart';

class EmployeePedidosScreen extends StatefulWidget {
  const EmployeePedidosScreen({super.key});

  @override
  State<EmployeePedidosScreen> createState() => _EmployeePedidosScreenState();
}

class _EmployeePedidosScreenState
    extends BaseState<EmployeePedidosScreen, EmployeePedidosController> {
  int isSelec = 1;
  String status = "Andamento";

  List<EmployeePedidosModel> pedidosAbertos = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      buscarPedidos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Historico de Pedidos",
          style: TextStyle(color: ColorsConstants.primaryColor),
        ),
        centerTitle: true,
        backgroundColor: ColorsConstants.azulColor,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      ),
      body: BlocConsumer<EmployeePedidosController, EmployeePedidosState>(
        listener: (context, state) async {
          switch (state) {
            case EmployeePedidosStateLoading():
              showLoader();
              break;
            case EmployeePedidosStateLoaded():
              hideLoader();
              break;

            case EmployeePedidosStateFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Problemas de conexão',
              );
              break;

            case EmployeePedidosStateSuccess():
              hideLoader();
              showSuccess('Sucesso');
              break;

            case EmployeePedidosStateInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return pedidosAbertos.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(
                    left: 8.0,
                    right: 8.0,
                    top: 20.0,
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        EmployeeFiltroPedidos(
                          onPressedCancelados: () {
                            isSelected(3);
                            buscarPedidos();
                          },
                          onPressedEmAndamento: () {
                            isSelected(1);
                            buscarPedidos();
                          },
                          onPressedFinalizados: () {
                            isSelected(2);
                            buscarPedidos();
                          },
                          isSelec: isSelec,
                        ),
                        const SizedBox(height: 14),

                        Expanded(
                          child: ListView.builder(
                            itemCount: pedidosAbertos.length,
                            itemBuilder: (context, index) {
                              EmployeePedidosModel pedido =
                                  pedidosAbertos[index];
                              return EmployeeCardPedidos(
                                isDark: isDark,
                                pedido: pedido,
                                onPressedFinalizar: () {
                                  Navigator.of(context).pushNamed(
                                    Rotas.clientFinalizarServico,
                                    arguments: {'idPedido': pedido.idPedido},
                                  );
                                },
                                onPressedCancelar: () async {
                                  await controller.cancelarPedidoServico(
                                    pedido.idPedido ?? 0,
                                  );
                                },
                                onPressedChat: () {
                                  Navigator.of(context).pushNamed(
                                    Rotas.chat,
                                    arguments: {
                                      'usuarioId': pedido.idCliente,
                                      'usuarioNome': pedido.cliente,
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cancel_outlined, size: 50),
                      Text(
                        status == "Andamento"
                            ? 'Não tem serviços em andamento.'
                            : status == "Finalizado"
                            ? 'Não tem serviços finalizados.'
                            : 'Não tem serviços cancelados',
                      ),
                    ],
                  ),
                );
        },
      ),
    );
  }

  void isSelected(int value) {
    if (value == 1) {
      setState(() {
        status = "Andamento";
      });
    }

    if (value == 2) {
      setState(() {
        status = "Finalizado";
      });
    }
    if (value == 3) {
      setState(() {
        status = "Cancelado";
      });
    }
    setState(() {
      isSelec = value;
    });
  }

  void buscarPedidos() async {
    final response = await controller.buscarPedidosEmployeee(status);
    setState(() {
      pedidosAbertos = response;
    });
  }
}
