import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/tema_sistema.dart';
import 'package:servicespro/src/controllers/chat_controller.dart';
import 'package:servicespro/src/pages/chats/chat_screen.dart';
import 'package:servicespro/src/pages/chats/messages_chat_por_usuario.dart';
import 'package:servicespro/src/states/chat_state.dart';

class ChatPrincipalScreen extends StatefulWidget {
  const ChatPrincipalScreen({super.key});

  @override
  State<ChatPrincipalScreen> createState() => _ChatPrincipalScreenState();
}

class _ChatPrincipalScreenState
    extends BaseState<ChatPrincipalScreen, ChatController> {
  List<MessagesChatPorUsuario> conversas = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscarMessagesGerais();
      setState(() {
        conversas = response;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conversas')),
      body: BlocConsumer<ChatController, ChatState>(
        listener: (context, state) async {
          switch (state) {
            case ChatInitial():
              showLoader();
              break;
            case ChatLoading():
              showLoader();
              break;
            case ChatLoaded():
              hideLoader();
              break;
            case ChatConnecting():
              showLoader();
              break;

            case ChatConnected():
              hideLoader();
              break;

            case ChatSuccess():
              hideLoader();
              break;

            case ChatFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case ChatReconnected():
              showLoader();
              break;

            case ChatDisconnected():
              showLoader();
              break;

            case ChatMessageReceived():
              hideLoader();

              break;
          }
        },
        builder: (context, state) {
          return SizedBox(
            width: context.percentWidth(1),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: conversas.length,
                      itemBuilder: (context, index) {
                        MessagesChatPorUsuario conversa = conversas[index];
                        return InkWell(
                          onTap: () async {
                            if (conversa.qtdeVisualizados != 0) {
                              await controller.visualizarConversa(
                                conversa.idMessage ?? 0,
                              );
                            }

                            navegarChat(
                              conversa.idFrom ?? 0,
                              conversa.nomeFrom ?? "",
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(9.0),
                            child: Container(
                              height: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: TemaSistema().temaSistema(context)
                                      ? Theme.of(context).colorScheme.surface
                                      : ColorsConstants.letrasColor,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(conversa.nomeFrom ?? ""),
                                      ),
                                      Visibility(
                                        visible: conversa.qtdeVisualizados != 0,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: CircleAvatar(
                                            radius: 13,
                                            child: Text(
                                              conversa.qtdeVisualizados
                                                          .toString() ==
                                                      '100'
                                                  ? '+99'
                                                  : conversa.qtdeVisualizados
                                                        .toString(),
                                              style: context.cusotomFontes.bold
                                                  .copyWith(fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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

  void navegarChat(int usuarioId, String usuarioNome) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<ChatController>(context, listen: false),
          child: ChatScreen(usuarioId: usuarioId, usuarioNome: usuarioNome),
        ),
      ),
    );
  }
}
