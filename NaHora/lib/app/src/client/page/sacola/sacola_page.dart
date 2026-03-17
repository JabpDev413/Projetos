import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_controller.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_state.dart';

class SacolaPage extends StatefulWidget {
  const SacolaPage({super.key});

  @override
  State<SacolaPage> createState() => _SacolaPageState();
}

class _SacolaPageState extends BaseState<SacolaPage, SacolaController> {
  List<SacolaModel> sacola = [];
  List<ProdutoModel> produtos = [];
  double total = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        sacola = arguments['sacola'];
        produtos = arguments['produtos'];
        total = arguments['valorTotal'];
      });

      controller.setSacola(sacola);
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrinho'),
        leading: Container(
          padding: EdgeInsets.only(right: 5),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: CircleAvatar(
            backgroundColor: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              splashColor: ColorsConstants.buttonColor,
              onTap: () {
                Navigator.of(context).pop(controller.getSacola());
              },
              child: Image.asset(
                ImageConstants.back,
                width: 30,
                height: 30,
                fit: BoxFit.cover,
                color: ColorsConstants.primaryColor,
              ),
            ),
          ),
        ),
      ),
      body: BlocConsumer<SacolaController, SacolaState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            success: () => showSuccess('SUCESSO'),
            // atualizaSacola: hideLoader,
            // removerProduto: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: produtos.length,
                    itemBuilder: (context, index) {
                      ProdutoModel produto = produtos[index];
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: context.percentWidth(0.6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 25,

                                      backgroundColor: Colors.transparent,
                                      backgroundImage: Image.network(
                                        produto.foto ?? "",
                                        width: 30,
                                        height: 30,
                                        fit: BoxFit.scaleDown,
                                      ).image,
                                    ),
                                    const SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: context.percentWidth(0.45),
                                          child: Text(
                                            produto.nome ?? "",

                                            style: context
                                                .cusotomFontes
                                                .textExtraBold
                                                .copyWith(
                                                  fontSize: 18,
                                                  color: ColorsConstants
                                                      .buttonColor,
                                                ),
                                            textAlign: TextAlign.left,
                                          ),
                                        ),
                                        SizedBox(
                                          width: context.percentWidth(0.45),
                                          child: Text(
                                            produto.descricao ?? "",
                                            style: context
                                                .cusotomFontes
                                                .textExtraBold
                                                .copyWith(fontSize: 12),
                                            // maxLines: 2,
                                            overflow: TextOverflow.visible,
                                          ),
                                        ),
                                        Text("R\$ ${produto.preco}"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(
                                width: context.percentWidth(0.3),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        setState(() {
                                          controller.removeProdutoSacola(
                                            produto.id ?? 0,
                                          );

                                          sacola = controller.getSacola();
                                          controller.setSacola(sacola);

                                          final aindaExisteNaSacola = sacola
                                              .any(
                                                (item) =>
                                                    item.produtoId ==
                                                    produto.id,
                                              );

                                          if (!aindaExisteNaSacola) {
                                            produtos.removeWhere(
                                              (p) => p.id == produto.id,
                                            );
                                          }
                                        });
                                      },
                                      icon: Image.asset(
                                        ImageConstants.remove,
                                        width: 20,
                                        height: 20,
                                        color: brightness == Brightness.light
                                            ? ColorsConstants.letrasColor
                                            : ColorsConstants.primaryColor,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                      child: Text(
                                        controller.state.sacola
                                                ?.firstWhere(
                                                  (item) =>
                                                      item.produtoId ==
                                                      produto.id,
                                                  orElse: () => SacolaModel(
                                                    produtoId: produto.id ?? 0,
                                                    quantidade: 0,
                                                    preco: produto.preco ?? 0.0,
                                                  ),
                                                )
                                                .quantidade
                                                .toString() ??
                                            '0',
                                        style: context
                                            .cusotomFontes
                                            .textExtraBold
                                            .copyWith(fontSize: 18),
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        ProdutoModel produtoModel =
                                            ProdutoModel(
                                              id: produto.id,
                                              nome: produto.nome,
                                              preco: produto.preco,
                                              foto: '',
                                              descricao: '',
                                            );
                                        controller.adicionaProdutoSacola(
                                          produtoModel,
                                        );
                                      },
                                      icon: Image.asset(
                                        ImageConstants.addGeral,
                                        width: 20,
                                        height: 20,

                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                        ],
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: context.percentWidth(0.9),
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.of(context).pushNamed(
                          Rotas.pagamento,
                          arguments: {
                            "produtos": produtos,
                            'valorTotal': controller.valorTotal,
                            "sacola": controller.state.sacola,
                          },
                        );
                      },
                      child: Text(
                        "Iniciar pagamento R\$ ${controller.valorTotal.toStringAsFixed(2)}",
                        style: context.cusotomFontes.textBold.copyWith(
                          color: ColorsConstants.letrasColor,
                        ),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
