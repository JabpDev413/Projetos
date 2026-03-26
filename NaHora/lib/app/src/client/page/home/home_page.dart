// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_icons.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/favorito/favorito_page.dart';
import 'package:nahora/app/src/client/page/home/home_controller.dart';
import 'package:nahora/app/src/client/page/home/home_state.dart';
import 'package:nahora/app/src/client/page/home/models/home_response.dart';
import 'package:nahora/app/src/client/page/home/models/promocoes_model.dart';
import 'package:nahora/app/src/client/page/home/widgets/custom_stack_home.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_page.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_page.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:nahora/app/src/widgets/custom_buttom_carrinho.dart';
import 'package:nahora/app/src/widgets/custom_rectangle.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BaseState<HomePage, HomeController> {
  List<SacolaModel> sacola = [];
  bool isAuth = false;
  int _currentIndex = 0;
  int qtdeNotificacoes = 0;

  @override
  void onReady() async {
    super.onReady();
    if (Provider.of<AuthProvider>(context, listen: false).isAuth) {
      Provider.of<WebSocketProvider>(context, listen: false).conectar();
    }
    await controller.listarProdutoAtivosEPromocoes();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      isAuth = Provider.of<AuthProvider>(context, listen: false).isAuth;
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        sacola = arguments['sacola'] ?? [];
      });

      controller.setSacola(sacola);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Consumer<WebSocketProvider>(
            builder: (_, value, state) {
              qtdeNotificacoes = value.notificacoesSemVisualizar;
              return Container(
                padding: EdgeInsets.only(right: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CircleAvatar(
                  backgroundColor: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    splashColor: ColorsConstants.buttonColor,
                    onTap: () {
                      if (isAuth) {
                        value.notificacao = 0;
                        setState(() {
                          qtdeNotificacoes = value.notificacoesSemVisualizar;
                        });
                        // Navigator.of(context).pushNamed(Rotas.notificacao);
                      } else {
                        Navigator.of(context).pushNamed(
                          Rotas.login,
                          arguments: {
                            "sacola": controller.state.sacola,
                            'valorTotal': controller.valorTotal,
                          },
                        );
                      }
                    },
                    child: Stack(
                      children: [
                        Icon(
                          isAuth
                              ? Icons.notifications_none
                              : Icons.person_outline_rounded,
                          size: 30,
                          color: ColorsConstants.focusColor,
                        ),
                        // Image.asset(
                        //   !isAuth
                        //       ? ImageConstants.user
                        //       : ImageConstants.notification,
                        //   width: 30,
                        //   height: 30,
                        //   fit: BoxFit.cover,
                        //   color: brightness == Brightness.light && isAuth
                        //       ? ColorsConstants.letrasColor
                        //       : brightness == Brightness.light && !isAuth
                        //       ? Colors.transparent
                        //       : brightness != Brightness.light && !isAuth
                        //       ? null
                        //       : ColorsConstants.primaryColor,
                        // ),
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
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: Visibility(
        visible: Provider.of<AuthProvider>(context, listen: false).isAuth,
        child: SafeArea(
          child: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: onTap,

            destinations: [
              NavigationDestination(
                icon: Icon(Icons.home_outlined, size: 20),
                selectedIcon: Icon(Icons.home, size: 20),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border_outlined, size: 20),
                selectedIcon: Icon(Icons.favorite_outlined, size: 20),
                label: 'Favoritos',
              ),

              NavigationDestination(
                icon: Icon(Icons.receipt_outlined, size: 20),
                selectedIcon: Icon(Icons.receipt, size: 20),
                label: 'Pedidos',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline, size: 20),
                selectedIcon: Icon(Icons.person, size: 20),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
      body: isAuth
          ? <Widget>[
              BlocConsumer<HomeController, HomeState>(
                listener: (context, state) {
                  state.status.matchAny(
                    any: hideLoader,
                    loading: showLoader,
                    loaded: hideLoader,
                    refresh: hideLoader,
                    // atualizaSacola: hideLoader,
                    // removerProduto: hideLoader,
                    failure: () {
                      showError(state.errorMessage ?? 'INTERNAL_ERROR');
                      hideLoader();
                    },
                  );
                },
                builder: (context, state) {
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: context.percentWidth(0.9),
                          height: context.percentHeight(0.13),
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                state.homeResponse?.produtosCategoria.length ??
                                0,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 1),
                            itemBuilder: (context, index) {
                              final cat =
                                  state.homeResponse!.produtosCategoria[index];

                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CustomRectangle(
                                  width: 120,
                                  height: 100,

                                  child: CustomStackHome(
                                    labelText: cat.categoria,
                                    // image: Image.asset(
                                    //   cat.categoria == 'Refrigerantes'
                                    //       ? ImageConstants.refri
                                    //       : cat.categoria == 'Veganos'
                                    //       ? ImageConstants.salad
                                    //       : cat.categoria == 'Sushi'
                                    //       ? ImageConstants.sushi
                                    //       : cat.categoria == 'Carnes'
                                    //       ? ImageConstants.meat
                                    //       : cat.categoria == 'Pizzas'
                                    //       ? ImageConstants.pizza
                                    //       : ImageConstants.hamburguer,
                                    //   height: 50,
                                    // ),
                                    image: FaIcon(
                                      IconMapper.getIcon(cat.icone),
                                      color: ColorsConstants.appBarColor,
                                      size: 30,
                                    ),
                                  ),
                                  onTap: () {
                                    navegarParaPaginas(cat.categoria);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        state.homeResponse?.produtosPromocoes != null
                            ? Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  alignment: Alignment.centerLeft,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: ColorsConstants.laranja.withOpacity(
                                      0.3,
                                    ),
                                  ),
                                  child: Text(
                                    "Promoções do dia.",
                                    style: context.cusotomFontes.textExtraBold
                                        .copyWith(
                                          fontSize: 20,
                                          color: ColorsConstants.laranja,
                                        ),
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                        SizedBox(
                          width: context.percentWidth(0.9),
                          height: context.percentHeight(0.48),
                          child: ListView.builder(
                            itemCount:
                                state.homeResponse?.produtosPromocoes.length ??
                                0,
                            itemBuilder: (context, index) {
                              PromocoesModel promo =
                                  state.homeResponse!.produtosPromocoes[index];
                              return Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: context.percentWidth(0.6),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            CircleAvatar(
                                              radius: 25,

                                              backgroundColor:
                                                  Colors.transparent,
                                              backgroundImage: NetworkImage(
                                                promo.foto,
                                                headers: {
                                                  "Authorization":
                                                      "Bearer ${Provider.of<AuthProvider>(context, listen: false).token}",
                                                },
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  promo.nome,

                                                  style: context
                                                      .cusotomFontes
                                                      .textExtraBold
                                                      .copyWith(
                                                        fontSize: 18,
                                                        color: ColorsConstants
                                                            .laranja,
                                                      ),
                                                ),
                                                SizedBox(
                                                  width: context.percentWidth(
                                                    0.45,
                                                  ),
                                                  child: Text(
                                                    promo.descricao,
                                                    style: context
                                                        .cusotomFontes
                                                        .textExtraBold
                                                        .copyWith(fontSize: 12),
                                                    // maxLines: 2,
                                                    overflow:
                                                        TextOverflow.visible,
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "R\$ ${promo.precoOriginal}",
                                                      style: TextStyle(
                                                        decoration:
                                                            TextDecoration
                                                                .lineThrough,
                                                        decorationColor:
                                                            ColorsConstants
                                                                .appBarMeatColor,
                                                        decorationThickness: 4,
                                                        decorationStyle:
                                                            TextDecorationStyle
                                                                .solid,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 15),
                                                    Text(
                                                      "R\$ ${promo.precoPromocional}",
                                                      style: TextStyle(
                                                        color: ColorsConstants
                                                            .laranja,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 14),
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
                                                controller.removeProdutoSacola(
                                                  promo.id,
                                                );
                                              },
                                              icon: Image.asset(
                                                ImageConstants.remove,
                                                width: 20,
                                                height: 20,
                                                color:
                                                    ThemeSistema().temaSistema(
                                                      context,
                                                    )
                                                    ? ColorsConstants.cardColor
                                                    : ColorsConstants
                                                          .letrasColor,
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
                                                              promo.id,
                                                          orElse: () => SacolaModel(
                                                            produtoId: promo.id,
                                                            quantidade: 0,
                                                            preco: promo
                                                                .precoPromocional,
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
                                                ProdutoModel
                                                produtoModel = ProdutoModel(
                                                  id: promo.id,
                                                  nome: promo.nome,
                                                  preco: promo.precoPromocional,
                                                  foto: '',
                                                  descricao: '',
                                                );
                                                controller
                                                    .adicionaProdutoSacola(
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
                                ],
                              );
                            },
                          ),
                        ),

                        if (state.sacola!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 8,
                                  bottom: 15,
                                ),
                                child: CustomButtomCarrinho(
                                  total:
                                      "R\$ ${controller.valorTotal.toStringAsFixed(2)}",
                                  onPressed: () async {
                                    bool isAuth = Provider.of<AuthProvider>(
                                      context,
                                      listen: false,
                                    ).isAuth;
                                    if (isAuth) {
                                      final resultado =
                                          await Navigator.of(context).pushNamed(
                                            Rotas.sacola,
                                            arguments: {
                                              "sacola": controller.state.sacola,
                                              'valorTotal':
                                                  controller.valorTotal,
                                              "produtos": montarProdutosSacola(
                                                sacola:
                                                    controller.state.sacola!,
                                                home: controller
                                                    .state
                                                    .homeResponse!,
                                              ),
                                            },
                                          );
                                      if (resultado != null &&
                                          resultado is List<SacolaModel>) {
                                        controller.setSacola(resultado);
                                        log(
                                          "Sacola atualizada: ${controller.state.sacola?.length}",
                                        );
                                      }
                                    } else {
                                      showError(
                                        "Faça login para acessar o carrinho.",
                                      );
                                      Navigator.of(context).pushNamed(
                                        Rotas.login,
                                        arguments: {
                                          "sacola": controller.state.sacola,
                                          'valorTotal': controller.valorTotal,
                                        },
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
              FavoritoPage(),
              PedidosPage(),
              PerfilPage(),
            ][_currentIndex]
          : BlocConsumer<HomeController, HomeState>(
              listener: (context, state) {
                state.status.matchAny(
                  any: hideLoader,
                  loading: showLoader,
                  loaded: hideLoader,
                  refresh: hideLoader,
                  // atualizaSacola: hideLoader,
                  // removerProduto: hideLoader,
                  failure: () {
                    showError(state.errorMessage ?? 'INTERNAL_ERROR');
                    hideLoader();
                  },
                );
              },
              builder: (context, state) {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: context.percentWidth(0.9),
                        height: context.percentHeight(0.13),
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount:
                              state.homeResponse?.produtosCategoria.length ?? 0,
                          separatorBuilder: (_, __) => const SizedBox(width: 1),
                          itemBuilder: (context, index) {
                            final cat =
                                state.homeResponse!.produtosCategoria[index];

                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomRectangle(
                                width: 120,
                                height: 100,
                                child: CustomStackHome(
                                  labelText: cat.categoria,
                                  // image: Image.asset(
                                  //   cat.categoria == 'Refrigerantes'
                                  //       ? ImageConstants.refri
                                  //       : cat.categoria == 'Veganos'
                                  //       ? ImageConstants.salad
                                  //       : cat.categoria == 'Sushi'
                                  //       ? ImageConstants.sushi
                                  //       : cat.categoria == 'Carnes'
                                  //       ? ImageConstants.meat
                                  //       : cat.categoria == 'Pizzas'
                                  //       ? ImageConstants.pizza
                                  //       : ImageConstants.hamburguer,
                                  //   height: 50,
                                  // ),
                                  image: FaIcon(
                                    IconMapper.getIcon(cat.icone),
                                    color: ColorsConstants.appBarColor,
                                    size: 30,
                                  ),
                                ),
                                onTap: () {
                                  navegarParaPaginas(cat.categoria);
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 14),
                      state.homeResponse?.produtosPromocoes != null
                          ? Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                padding: EdgeInsets.all(8),
                                alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: ColorsConstants.laranja.withOpacity(
                                    0.3,
                                  ),
                                ),
                                child: Text(
                                  "Promoções do dia.",
                                  style: context.cusotomFontes.textExtraBold
                                      .copyWith(
                                        fontSize: 20,
                                        color: ColorsConstants.laranja,
                                      ),
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        width: context.percentWidth(0.9),
                        height: context.percentHeight(0.45),
                        child: ListView.builder(
                          itemCount:
                              state.homeResponse?.produtosPromocoes.length ?? 0,
                          itemBuilder: (context, index) {
                            PromocoesModel promo =
                                state.homeResponse!.produtosPromocoes[index];
                            return Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: context.percentWidth(0.6),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          CircleAvatar(
                                            radius: 25,

                                            backgroundColor: Colors.transparent,
                                            backgroundImage: NetworkImage(
                                              promo.foto,
                                              headers: {
                                                "Authorization":
                                                    "Bearer ${Provider.of<AuthProvider>(context, listen: false).token}",
                                              },
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                promo.nome,

                                                style: context
                                                    .cusotomFontes
                                                    .textExtraBold
                                                    .copyWith(
                                                      fontSize: 18,
                                                      color: ColorsConstants
                                                          .laranja,
                                                    ),
                                              ),
                                              SizedBox(
                                                width: context.percentWidth(
                                                  0.45,
                                                ),
                                                child: Text(
                                                  promo.descricao,
                                                  style: context
                                                      .cusotomFontes
                                                      .textExtraBold
                                                      .copyWith(fontSize: 12),
                                                  // maxLines: 2,
                                                  overflow:
                                                      TextOverflow.visible,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Text(
                                                    "R\$ ${promo.precoOriginal}",
                                                    style: TextStyle(
                                                      decoration: TextDecoration
                                                          .lineThrough,
                                                      decorationColor:
                                                          ColorsConstants
                                                              .appBarMeatColor,
                                                      decorationThickness: 4,
                                                      decorationStyle:
                                                          TextDecorationStyle
                                                              .solid,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 15),
                                                  Text(
                                                    "R\$ ${promo.precoPromocional}",
                                                    style: TextStyle(
                                                      color: ColorsConstants
                                                          .laranja,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 14),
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
                                              controller.removeProdutoSacola(
                                                promo.id,
                                              );
                                            },
                                            icon: Image.asset(
                                              ImageConstants.remove,
                                              width: 20,
                                              height: 20,
                                              color:
                                                  ThemeSistema().temaSistema(
                                                    context,
                                                  )
                                                  ? ColorsConstants.cardColor
                                                  : ColorsConstants.letrasColor,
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
                                                            promo.id,
                                                        orElse: () => SacolaModel(
                                                          produtoId: promo.id,
                                                          quantidade: 0,
                                                          preco: promo
                                                              .precoPromocional,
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
                                                    id: promo.id,
                                                    nome: promo.nome,
                                                    preco:
                                                        promo.precoPromocional,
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
                              ],
                            );
                          },
                        ),
                      ),

                      if (state.sacola!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                bottom: 15,
                              ),
                              child: CustomButtomCarrinho(
                                total:
                                    "R\$ ${controller.valorTotal.toStringAsFixed(2)}",
                                onPressed: () {
                                  bool isAuth = Provider.of<AuthProvider>(
                                    context,
                                    listen: false,
                                  ).isAuth;
                                  if (isAuth) {
                                    //   Navigator.of(context).pushNamed(
                                    //   Rotas.carrinho,
                                    //   arguments: {
                                    //     "sacola": controller.getSacola(),
                                    //     'valorTotal': controller.valorTotal,
                                    //   },
                                    // );
                                  } else {
                                    showError(
                                      "Faça login para acessar o carrinho.",
                                    );
                                    Navigator.of(context).pushNamed(
                                      Rotas.login,
                                      arguments: {
                                        "sacola": controller.state.sacola,
                                        'valorTotal': controller.valorTotal,
                                      },
                                    );
                                  }
                                },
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

  void navegarParaPaginas(String categoria) async {
    final resultado = await Navigator.of(context).pushNamed(
      Rotas.menu,
      arguments: {
        "sacola": controller.state.sacola,
        'categoria': categoria,
        'produtos':
            controller.state.homeResponse?.produtosCategoria
                .firstWhere((cat) => cat.categoria == categoria)
                .produtos ??
            [],
      },
    );
    if (resultado != null && resultado is List<SacolaModel>) {
      controller.setSacola(resultado);
      log("Sacola atualizada: ${controller.state.sacola?.length}");
    }
  }

  void onTap(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  List<ProdutoModel> montarProdutosSacola({
    required List<SacolaModel> sacola,
    required HomeResponse home,
  }) {
    final Map<int, ProdutoModel> mapa = {};
    final idsSacola = sacola.map((e) => e.produtoId).toSet();

    /// produtos das categorias
    for (var categoria in home.produtosCategoria) {
      for (var produto in categoria.produtos) {
        if (idsSacola.contains(produto.id)) {
          mapa[produto.id ?? 0] = produto;
        }
      }
    }

    /// produtos das promoções
    for (var promo in home.produtosPromocoes) {
      if (idsSacola.contains(promo.id)) {
        mapa[promo.id] = ProdutoModel(
          id: promo.id,
          nome: promo.nome,
          descricao: promo.descricao,
          preco: promo.precoPromocional, // usa preço promo
          foto: promo.foto,
        );
      }
    }

    return mapa.values.toList();
  }
}
