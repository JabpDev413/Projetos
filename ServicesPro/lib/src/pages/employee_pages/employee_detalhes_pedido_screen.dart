import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/core/ui/widgets/formaters.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_controller.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_state.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/model/pedidos_pro_prestador_model.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/widgets/employee/pedidos/employee_detalhes_pedido.dart';

class EmployeeDetalhesPedidoScreen extends StatefulWidget {
  final PedidosProPrestadorModel pedidosProPrestadorModel;
  const EmployeeDetalhesPedidoScreen({
    super.key,
    required this.pedidosProPrestadorModel,
  });

  @override
  State<EmployeeDetalhesPedidoScreen> createState() =>
      _EmployeeDetalhesPedidoScreenState();
}

class _EmployeeDetalhesPedidoScreenState
    extends BaseState<EmployeeDetalhesPedidoScreen, EmployeeHomeController> {
  late PedidosProPrestadorModel pedidosProPrestadorModel;
  NetworkImage foto = NetworkImage("");
  @override
  void initState() {
    super.initState();
    pedidosProPrestadorModel = widget.pedidosProPrestadorModel;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        if (pedidosProPrestadorModel.fotoCliente != null) {
          foto = NetworkImage(
            pedidosProPrestadorModel.fotoCliente ?? "",
            headers: {
              "Authorization":
                  "Bearer ${Provider.of<AuthProvider>(context, listen: false).token}",
            },
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: ColorsConstants.primaryColor),
        ),
        backgroundColor: ColorsConstants.azulColor,
        title: Text(
          'Detalhes do pedido.',
          style: context.cusotomFontes.bold.copyWith(
            color: ColorsConstants.primaryColor,
          ),
        ),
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
              Navigator.of(context).pushNamed(
                Rotas.chatEspecifico,
                arguments: {
                  'usuarioId': pedidosProPrestadorModel.idCliente,
                  'usuarioNome': pedidosProPrestadorModel.nomeCliente,
                  'message': pedidosProPrestadorModel.titulo,
                },
              );
              break;

            case EmployeeHomeInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: EmployeeDetalhesPedido(
                backgroundImage: foto,
                nomeCliente: pedidosProPrestadorModel.nomeCliente ?? "",
                label1: pedidosProPrestadorModel.avalicao.toString(),
                // label2: '(150 avaliações)',
                icon: Icons.star,
                color: Colors.yellow,
                telefone: Formaters.mascararTelefone(
                  pedidosProPrestadorModel.telefone ?? "",
                ),
                localizacao: Formaters.mascararEndereco(
                  pedidosProPrestadorModel.endereco ?? "",
                ),
                categoriaServico: pedidosProPrestadorModel.categoria ?? "",
                nomeServico: pedidosProPrestadorModel.titulo ?? "",
                descricaoServico: pedidosProPrestadorModel.descricao ?? "",
                dataPublicacao:
                    'Publicado em: ${formatarData(pedidosProPrestadorModel.dataPublicacao)}',
                onPressedAceitar: () async {
                  await controller.aceitarPedido(
                    pedidosProPrestadorModel.idPedido ?? 0,
                  );
                },

                child: pedidosProPrestadorModel.fotoCliente == null
                    ? Text(getNome())
                    : null,
              ),
            ),
          );
        },
      ),
    );
  }

  String getNome() {
    if (pedidosProPrestadorModel.nomeCliente!.isEmpty ||
        pedidosProPrestadorModel.nomeCliente == null) {
      return "";
    }
    String nomefinal = "";
    List<String> nomes = pedidosProPrestadorModel.nomeCliente!.split(" ");
    if (nomes.length > 1) {
      nomefinal = '${nomes[0][0]}${nomes[nomes.length - 1][0]}';
    } else {
      try {
        nomefinal = nomes[0].substring(0, 2);
      } catch (e) {
        nomefinal = pedidosProPrestadorModel.nomeCliente!;
      }
    }
    return nomefinal;
  }
}
