import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_controller.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_state.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedido_produto_response.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';
import 'package:nahora/app/src/widgets/custom_card_favorito.dart';

class FavoritoPage extends StatefulWidget {
  const FavoritoPage({super.key});

  @override
  State<FavoritoPage> createState() => _FavoritoPageState();
}

class _FavoritoPageState extends BaseState<FavoritoPage, FavoritoController> {
  List<PedidosModel>? pedidosModel = [];

  @override
  void onReady() async {
    super.onReady();
    await controller.listarFavoritos();
    setState(() {
      pedidosModel = controller.state.favorito;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<FavoritoController, FavoritoState>(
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
              await controller.listarFavoritos();
              setState(() {
                pedidosModel = controller.state.favorito;
              });
            },
            child: Center(
              child: pedidosModel!.isNotEmpty
                  ? ListView.builder(
                      itemCount: pedidosModel?.length,
                      itemBuilder: (context, index) {
                        PedidosModel pedido = pedidosModel![index];
                        List<PedidoProdutoResponse>? produtos = pedido.produto;
                        return CustomCardFavorito(
                          favorite: pedido.favorito,
                          onPressedFavorito: () async {
                            await controller.marcarFavorito(
                              pedido.pedidoId ?? 0,
                            );

                            await controller.listarFavoritos();

                            setState(() {
                              pedidosModel = controller.state.favorito;
                            });
                          },
                          nomeProduto: produtos!
                              .map((e) => "- ${e.produtoNome}")
                              .join("\n"),
                          preco: "R\$ ${pedido.produtoPreco}",
                          descricao: produtos
                              .map(
                                (e) =>
                                    "- ${e.quantidade}x ${e.produtosDescricao}",
                              )
                              .join("\n"),

                          onPressedAcompanharPedido: () async {
                            await controller.refazerPedido(
                              pedido.pedidoId ?? 0,
                            );
                          },
                        );
                      },
                    )
                  : SizedBox(
                      width: context.percentWidth(0.9),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(
                            Icons.cancel_outlined,
                            size: 60,
                            color: ColorsConstants.appBarMeatColor,
                          ),
                          SizedBox(
                            width: context.percentWidth(0.5),
                            child: Text(
                              "Nenhum item encontrado. Se quiser adicionar algum item na lista por favor vá na aba pedidos e marque-o.",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
