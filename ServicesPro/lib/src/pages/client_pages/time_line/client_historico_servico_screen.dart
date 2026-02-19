import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/src/models/client/historico_servico/client_timeline_item.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_controller.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_state.dart';

import 'package:servicespro/src/widgets/client/client_historico_servico/card_historico_servico.dart';
import 'package:servicespro/src/widgets/client/client_historico_servico/linha_tempo_historico_servico.dart';
import 'package:servicespro/src/widgets/custom_button.dart';

class ClientHistoricoServicoScreen extends StatefulWidget {
  const ClientHistoricoServicoScreen({super.key});

  @override
  State<ClientHistoricoServicoScreen> createState() =>
      _ClientHistoricoServicoScreenState();
}

class _ClientHistoricoServicoScreenState
    extends
        BaseState<
          ClientHistoricoServicoScreen,
          ClientHistoricoServicoController
        > {
  ClientTimelineItem items = ClientTimelineItem();

  Color activeColor = ColorsConstants.azulColor;
  Color inactiveColor = ColorsConstants.primaryColor;
  int idPedido = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;

      setState(() {
        idPedido = arguments['idPedido'];
      });
      final response = await controller.buscarTimeLine(idPedido);
      setState(() {
        items = response;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Timeline do Serviço')),
      body:
          BlocConsumer<
            ClientHistoricoServicoController,
            ClientHistoricoServicoState
          >(
            listener: (context, state) async {
              switch (state) {
                case ClientHistoricoServicoLoading():
                  showLoader();
                  break;
                case ClientHistoricoServicoLoaded():
                  hideLoader();
                  break;

                case ClientHistoricoServicoFailure(:final errorMessage):
                  hideLoader();
                  showError(
                    errorMessage!.isNotEmpty
                        ? errorMessage
                        : 'Problemas de conexão',
                  );
                  break;

                case ClientHistoricoServicoSuccess():
                  hideLoader();
                  showSuccess('Sucesso');
                  break;

                case ClientHistoricoServicoInitial():
                  hideLoader();
                  break;
              }
            },
            builder: (context, state) {
              return Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CardHistoricoServico(
                          isDark: isDark,
                          categoria: '${items.categoria} • ${items.prestador}',
                          status: 'Em Andamento',
                          title: items.title ?? "",
                        ),
                      ),
                      const SizedBox(height: 14),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            "Historico do Serviço",
                            style: context.cusotomFontes.black.copyWith(
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                      LinhaTempoHistoricoServico(
                        date: formatarData(items.dataPublicacao) ?? "",
                        descricao:
                            "Você solicitou o serviço de ${items.categoria}",
                        title: 'Serviço Solicitado',
                        colorIcon: items.dataPublicacao != null
                            ? activeColor
                            : inactiveColor,
                        colorLinha: items.dataPublicacao != null
                            ? activeColor
                            : inactiveColor,
                      ),
                      LinhaTempoHistoricoServico(
                        date: formatarData(items.dataModificacao) ?? "",
                        descricao:
                            "${items.prestador} aceitou sua solicitação ",
                        title: 'Profissional Aceito',
                        colorIcon: items.dataModificacao != null
                            ? activeColor
                            : inactiveColor,
                        colorLinha: items.dataModificacao != null
                            ? activeColor
                            : inactiveColor,
                      ),
                      LinhaTempoHistoricoServico(
                        date: formatarData(items.dataFinalizado) ?? "",
                        descricao: 'Aguardando finalização do trabalho',
                        title: 'Serviço Concluído',
                        colorIcon: items.dataFinalizado != null
                            ? activeColor
                            : inactiveColor,
                        colorLinha: items.dataFinalizado != null
                            ? activeColor
                            : inactiveColor,
                      ),
                      //! botao aparece se o status ainda nao esta como finalizado
                      CustomButton(
                        label: 'Contatar ao prestador',
                        onPressed: () {
                          Navigator.of(context).pushNamed(
                            Rotas.chatEspecifico,
                            arguments: {
                              'usuarioId': items.idPrestador,
                              'usuarioNome': items.prestador,
                            },
                          );
                        },
                        width: context.percentWidth(0.9),
                        height: 50,
                      ),
                      const SizedBox(height: 14),
                      CustomButton(
                        label: 'Cancelar serviço',
                        onPressed: () async {
                          await controller.cancelarServico(idPedido);
                        },
                        width: context.percentWidth(0.9),
                        height: 50,
                        backgroundColor: WidgetStateProperty.all(
                          ColorsConstants.primaryColor.withOpacity(0.60),
                        ),
                        style: context.cusotomFontes.bold.copyWith(
                          color: ColorsConstants.letrasColor,
                        ),
                      ),
                      const SizedBox(height: 14),
                      //! aparece quando o status é finalizado
                      CustomButton(
                        label: 'Confirmar finalização do serviço',
                        onPressed: () {
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            Rotas.clientFinalizarServico,
                            (route) => false,
                            arguments: {'idPedido': idPedido},
                          );
                        },
                        width: context.percentWidth(0.9),
                        height: 50,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}
