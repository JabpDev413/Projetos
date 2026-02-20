import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/src/models/usuario_model.dart';
import 'package:servicespro/src/pages/employee_pages/employee_detalhes_pedido_screen.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_controller.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_state.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/providers/web_socket_provider.dart';
import 'package:servicespro/src/widgets/employee/home/container_avaliacao_trabalhos.dart';
import 'package:servicespro/src/widgets/employee/home/container_servicos_disponiveis.dart';

class EmployeeHomeScreen extends StatefulWidget {
  const EmployeeHomeScreen({super.key});

  @override
  State<EmployeeHomeScreen> createState() => _EmployeeHomeScreenState();
}

class _EmployeeHomeScreenState
    extends BaseState<EmployeeHomeScreen, EmployeeHomeController> {
  UsuarioModel usuarioModel = UsuarioModel();
  int qtdeNotificacoes = 0;
  List<PedidosProPrestadorModel> pedidos = [];
  List<PedidosProPrestadorModel> pedidosPrioridade = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscarPedidosProPrestador();
      setState(() {
        usuarioModel = Provider.of<AuthProvider>(
          context,
          listen: false,
        ).usuarioModel;
        pedidos = response;
        pedidosPrioridade = pedidos.where((e) => e.prioridade == true).toList();
        // pedidos.any((e) => e.prioridade == true)
        //     ? pedidos.where((e) => e.prioridade == true).toList()
        //     : pedidos
        //           .where(
        //             (e) => e.idCategoria == usuarioModel.categoriaPrestador,
        //           )
        //           .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 150,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Bem-vindo, ${usuarioModel.nome}!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ContainerAvaliacaoTrabalhos(
                      label1: usuarioModel.avalicao.toString(),
                      label2: 'De avaliação',
                      icon: Icons.star,
                      color: Colors.yellow,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: ContainerAvaliacaoTrabalhos(
                      label1: usuarioModel.qtdeServicos.toString(),
                      label2: 'Serviços concluídos',
                      icon: Icons.home_repair_service_outlined,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        backgroundColor: ColorsConstants.azulColor,
        actions: [
          Consumer<WebSocketProvider>(
            builder: (_, value, state) {
              qtdeNotificacoes = value.qtdeNotificacoes;
              return Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  splashRadius: 5,

                  onPressed: () {
                    value.qtdNotificacoes = 0;
                    setState(() {
                      qtdeNotificacoes = value.qtdeNotificacoes;
                    });
                    Navigator.of(context).pushNamed(Rotas.chat);
                  },
                  icon: Stack(
                    children: [
                      CircleAvatar(
                        child: Icon(Icons.notifications_none, size: 25),
                      ),
                      if (qtdeNotificacoes > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: CircleAvatar(
                            radius: 8,
                            backgroundColor: Colors.red,
                            child: Text(
                              qtdeNotificacoes.toString(),
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<EmployeeHomeController, EmployeeHomeState>(
        listener: (context, state) async {
          switch (state) {
            case EmployeeHomeLoading():
              showLoader();
              break;
            case EmployeeHomeLoaded():
              hideLoader();
              break;

            case EmployeeHomeFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Problemas de conexão',
              );
              break;

            case EmployeeHomeSuccess():
              hideLoader();
              showSuccess('Sucesso');
              break;

            case EmployeeHomeInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return pedidosPrioridade.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Serviços em destaque",
                          style: context.cusotomFontes.bold.copyWith(
                            fontSize: 20,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Expanded(
                        child: ListView.builder(
                          itemCount: pedidosPrioridade.length,
                          itemBuilder: (context, index) {
                            PedidosProPrestadorModel pedido =
                                pedidosPrioridade[index];
                            return Column(
                              children: [
                                Center(
                                  child: ContainerServicosDisponiveis(
                                    dataPublicacao:
                                        formatarData(
                                          pedido.dataPublicacao ??
                                              DateTime.now(),
                                        ) ??
                                        "",
                                    prio: pedido.prioridade ?? false,
                                    prioridade: pedido.prioridade == true
                                        ? "Prioridade Urgente"
                                        : "Prioridade Normal",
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
                                ),
                                SizedBox(height: 16),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cancel_outlined),
                      Text('Não tem serviços com prioridade para você.'),
                    ],
                  ),
                );
        },
      ),
    );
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
}
