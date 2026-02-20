import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/src/models/usuario_model.dart';
import 'package:servicespro/src/pages/employee_pages/employee_detalhes_pedido_screen.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_controller.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_controller.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_state.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/widgets/employee/home/container_servicos_disponiveis.dart';

class EmployeeServicosScreen extends StatefulWidget {
  const EmployeeServicosScreen({super.key});

  @override
  State<EmployeeServicosScreen> createState() => _EmployeeServicosScreenState();
}

class _EmployeeServicosScreenState
    extends BaseState<EmployeeServicosScreen, EmployeeServicosController> {
  bool isSelect = false;
  List<PedidosProPrestadorModel> pedidosController = [];
  List<PedidosProPrestadorModel> pedidosCategoria = [];
  List<PedidosProPrestadorModel> pedidosSugestoes = [];
  UsuarioModel usuarioModel = UsuarioModel();
  final pesquisaController = TextEditingController();
  @override
  void initState() {
    super.initState();
    usuarioModel = Provider.of<AuthProvider>(
      context,
      listen: false,
    ).usuarioModel;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscarPedidosProPrestador();

      setState(() {
        pedidosController = response;
        pedidosCategoria = pedidosController
            .where((e) => e.prioridade == false)
            .toList();
      });
    });
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Serviços Disponíveis",
          style: context.cusotomFontes.black.copyWith(
            fontSize: 20,
            color: ColorsConstants.primaryColor,
          ),
        ),

        centerTitle: true,
        backgroundColor: ColorsConstants.azulColor,
        elevation: 0,
      ),
      body: BlocConsumer<EmployeeServicosController, EmployeeServicosState>(
        listener: (context, state) async {
          switch (state) {
            case EmployeeServicosLoading():
              showLoader();
              break;
            case EmployeeServicosLoaded():
              hideLoader();
              break;

            case EmployeeServicosFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Problemas de conexão',
              );
              break;

            case EmployeeServicosSuccess():
              hideLoader();
              showSuccess('Sucesso');
              break;

            case EmployeeServicosInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return pedidosCategoria.isNotEmpty || pedidosSugestoes.isNotEmpty
              ? SingleChildScrollView(
                  child: Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 14),
                        Container(
                          width: context.percentWidth(0.95),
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
                              hintText: 'Buscar serviços, ex: Elétirca',
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.search),
                              isDense: true,
                            ),
                            onChanged: (value) {
                              buscarPrestadorPorCategoria(value);
                            },
                            controller: pesquisaController,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: SizedBox(
                            child: Row(
                              children: [
                                // Container(
                                //   width: 80,
                                //   height: 40,
                                //   decoration: BoxDecoration(
                                //     border: Border.all(
                                //       width: 1,
                                //       color: ColorsConstants.azulColor,
                                //     ),
                                //     borderRadius: BorderRadius.circular(18),
                                //     color: isSelect == 1
                                //         ? ColorsConstants.secundaryColor.withOpacity(0.25)
                                //         : Theme.of(context).colorScheme.surface,
                                //   ),
                                //   child: TextButton(
                                //     onPressed: () {
                                //       isSelected(1);
                                //     },
                                //     child: Text(
                                //       "Preços",
                                //       style: context.cusotomFontes.regular.copyWith(
                                //         color: isSelect == 1 && isDark
                                //             ? ColorsConstants.primaryColor
                                //             : isSelect == 1 && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : isSelect != 1 && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : ColorsConstants.azulColor,
                                //         fontSize: 14,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                // const SizedBox(width: 14),
                                // Container(
                                //   // width: 80,
                                //   height: 40,
                                //   decoration: BoxDecoration(
                                //     border: Border.all(
                                //       width: 1,
                                //       color: ColorsConstants.azulColor,
                                //     ),
                                //     borderRadius: BorderRadius.circular(18),
                                //     color: isSelect
                                //         ? ColorsConstants.secundaryColor.withOpacity(
                                //             0.25,
                                //           )
                                //         : Theme.of(context).colorScheme.surface,
                                //   ),
                                //   child: TextButton(
                                //     onPressed: () {
                                //       isSelected();
                                //     },
                                //     child: Text(
                                //       "Categoria",
                                //       style: context.cusotomFontes.regular.copyWith(
                                //         color: isSelect && isDark
                                //             ? ColorsConstants.primaryColor
                                //             : isSelect && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : !isSelect && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : ColorsConstants.azulColor,
                                //         fontSize: 14,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                                // const SizedBox(width: 14),
                                // Container(
                                //   // width: 80,
                                //   height: 40,
                                //   decoration: BoxDecoration(
                                //     border: Border.all(
                                //       width: 1,
                                //       color: ColorsConstants.azulColor,
                                //     ),
                                //     borderRadius: BorderRadius.circular(18),
                                //     color: isSelect == 3
                                //         ? ColorsConstants.secundaryColor.withOpacity(0.25)
                                //         : Theme.of(context).colorScheme.surface,
                                //   ),
                                //   child: TextButton(
                                //     onPressed: () {
                                //       isSelected(3);
                                //     },
                                //     child: Text(
                                //       "Prioridade",
                                //       style: context.cusotomFontes.regular.copyWith(
                                //         color: isSelect == 3 && isDark
                                //             ? ColorsConstants.primaryColor
                                //             : isSelect == 3 && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : isSelect != 3 && !isDark
                                //             ? ColorsConstants.letrasColor
                                //             : ColorsConstants.azulColor,
                                //         fontSize: 14,
                                //       ),
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        SizedBox(
                          height: context.percentHeight(0.6),
                          width: context.percentWidth(0.9),
                          child: ListView.builder(
                            itemCount: pedidosSugestoes.isEmpty
                                ? pedidosCategoria.length
                                : pedidosSugestoes.length,
                            itemBuilder: (context, index) {
                              PedidosProPrestadorModel pedido =
                                  pedidosSugestoes.isEmpty
                                  ? pedidosCategoria[index]
                                  : pedidosSugestoes[index];
                              return Column(
                                children: [
                                  ContainerServicosDisponiveis(
                                    dataPublicacao:
                                        formatarData(
                                          pedido.dataPublicacao ??
                                              DateTime.now(),
                                        ) ??
                                        "",
                                    prio: pedido.prioridade ?? false,
                                    prioridade: '',
                                    categoria: pedido.categoria ?? "",
                                    servico: pedido.titulo ?? "",
                                    descricaoServico: pedido.descricao ?? "",
                                    onPressedDetalhes: () {
                                      // Navigator.of(
                                      //   context,
                                      // ).pushNamed(Rotas.employeeDetalhesServico);

                                      navegarPaginaDetalhePedido(pedido);
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                ],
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
                      Icon(Icons.cancel_outlined),
                      Text('Não tem serviços com disponiveis para você.'),
                    ],
                  ),
                );
        },
      ),
    );
  }

  void isSelected() {
    setState(() {
      isSelect = !isSelect;
    });
    if (isSelect) {
      setState(() {
        pedidosCategoria = pedidosController
            .where((e) => e.idCategoria == usuarioModel.categoriaPrestador)
            .toList();
      });
    } else {
      setState(() {
        pedidosCategoria = pedidosController
            .where((e) => e.prioridade == false)
            .toList();
      });
    }
  }

  void navegarPaginaDetalhePedido(PedidosProPrestadorModel pedido) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<EmployeeHomeController>(context, listen: false),
          child: EmployeeDetalhesPedidoScreen(pedidosProPrestadorModel: pedido),
        ),
      ),
    );
  }

  void buscarPrestadorPorCategoria(String value) {
    String categoria = value;
    // setState(() {
    //   sugestoes = usuarioPrestadorModel
    //       .where((p) => p.categoriaNome!.toLowerCase().contains(value.toLowerCase()))
    //       .toList();
    // });
    setState(() {
      isSelect = false;
      pedidosSugestoes = pedidosController
          .where(
            (p) => p.categoria!.toLowerCase().contains(categoria.toLowerCase()),
          )
          .toList();
    });
  }
}
