import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/menu/menu_controllers.dart';
import 'package:nahora/app/src/client/page/menu/menu_state.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:provider/provider.dart';

//**
// 1 => SALDAS
// 2 => CARNES
// 3 => PIZZAS
// 4 => SUSHI
// 5 => REFRIGERANTES
// 6 => HAMBURGUER
// */

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends BaseState<MenuPage, MenuControllers> {
  String categoria = '';
  List<SacolaModel> sacola = [];
  List<ProdutoModel> produtos = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        sacola = arguments['sacola'];
        categoria = arguments['categoria'];
        produtos = arguments['produtos'];
      });

      controller.setSacola(sacola);
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return Scaffold(
      appBar: AppBar(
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
        title: Text(
          categoria,
          style: context.cusotomFontes.textExtraBold.copyWith(
            color: ColorsConstants.primaryColor,
          ),
          textAlign: TextAlign.left,
        ),
        backgroundColor: categoria == 'Veganos'
            ? ColorsConstants.appBarVeganColor
            : categoria == 'Carnes'
            ? ColorsConstants.appBarMeatColor
            : ColorsConstants.appBarColor,
      ),
      body: BlocConsumer<MenuControllers, MenuState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            atualizaSacola: hideLoader,
            // removerProduto: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListView.builder(
                    itemCount: produtos.length,
                    itemBuilder: (context, index) {
                      ProdutoModel produto = produtos[index];
                      return Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: 25,

                                  backgroundColor: Colors.transparent,
                                  backgroundImage: Image.network(
                                    produto.foto ?? "",
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.cover,
                                    headers: {
                                      'Authorization':
                                          'Bearer ${Provider.of<AuthProvider>(context, listen: false).token}', // O token que você recupera do seu AuthProvider
                                      'Content-Type': 'application/json',
                                    },
                                  ).image,
                                ),
                                const SizedBox(width: 5),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      produto.nome ?? "",

                                      style: context.cusotomFontes.textExtraBold
                                          .copyWith(
                                            fontSize: 18,
                                            color:
                                                ColorsConstants.promocoesColor,
                                          ),
                                    ),
                                    SizedBox(
                                      width: context.percentWidth(0.5),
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    controller.removeProdutoSacola(
                                      produto.id ?? 0,
                                    );
                                  },
                                  icon: Image.asset(
                                    ImageConstants.remove,
                                    width: 23,
                                    height: 23,
                                    color: brightness == Brightness.light
                                        ? ColorsConstants.letrasColor
                                        : ColorsConstants.primaryColor,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Text(
                                  controller.state.sacola
                                          ?.firstWhere(
                                            (item) =>
                                                item.produtoId == produto.id,
                                            orElse: () => SacolaModel(
                                              produtoId: produto.id ?? 0,
                                              quantidade: 0,
                                              preco: produto.preco ?? 0.0,
                                            ),
                                          )
                                          .quantidade
                                          .toString() ??
                                      '0',
                                  style: context.cusotomFontes.textExtraBold
                                      .copyWith(fontSize: 18),
                                ),
                                IconButton(
                                  onPressed: () {
                                    ProdutoModel produtoModel = ProdutoModel(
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
                                    width: 23,
                                    height: 23,

                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
