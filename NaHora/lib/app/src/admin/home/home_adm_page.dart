// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_icons.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/admin/categorias/categorias_page.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_page.dart';
import 'package:nahora/app/src/admin/pagamentos/pagamentos_page.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_page.dart';
import 'package:nahora/app/src/admin/produto/produto_page.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:nahora/app/src/provider/web_socket_chanel_provider.dart';
import 'package:provider/provider.dart';

class HomeAdmPage extends StatefulWidget {
  const HomeAdmPage({super.key});

  @override
  State<HomeAdmPage> createState() => _HomeAdmPageState();
}

class _HomeAdmPageState extends State<HomeAdmPage> {
  int selectedIndex = 0;
  int qtdeNotificacoes = 0;
  UsuarioModel admModel = UsuarioModel();
  @override
  void initState() {
    super.initState();

    setState(() {
      admModel = Provider.of<AdmProvider>(context, listen: false).usuarioModel;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (Provider.of<AdmProvider>(context, listen: false).isAuth) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Provider.of<WebSocketChanelProvider>(context, listen: false).conectar();
      });
    }
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 800) {
          return const Center(
            child: Text(
              "Aumente o tamanho da janela para usar o painel",
              style: TextStyle(fontSize: 20, color: ColorsConstants.black),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(
            actions: [
              Row(
                children: [
                  Consumer<WebSocketChanelProvider>(
                    builder: (_, value, state) {
                      qtdeNotificacoes = value.notificacoesSemVisualizar;
                      return Container(
                        // padding: EdgeInsets.only(right: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CircleAvatar(
                          backgroundColor: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            splashColor: ColorsConstants.buttonColor,
                            onTap: () {
                              value.notificacao = 0;
                              setState(() {
                                qtdeNotificacoes =
                                    value.notificacoesSemVisualizar;
                              });
                              // Navigator.of(
                              //   context,
                              // ).pushNamed(Rotas.notificacao);
                            },
                            child: Stack(
                              children: [
                                Image.asset(
                                  ImageConstants.notification,
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.cover,
                                  color: ColorsConstants.primaryColor,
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
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 15),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        CircleAvatar(radius: 20, child: Text(getNome())),
                        const SizedBox(width: 5),
                        Text(
                          admModel.nome ?? "",
                          style: context.cusotomFontes.textExtraBold.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        CustomIcons.painel,
                        color: ColorsConstants.buttonColor,
                        width: 60,
                        height: 60,
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'DeliveryAdmin',
                            style: context.cusotomFontes.textBold.copyWith(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Painel de Gestão',
                            style: context.cusotomFontes.textRegular.copyWith(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8, left: 18),
                  child: Text(
                    'Menu',
                    style: context.cusotomFontes.textBoldItalic.copyWith(
                      fontSize: 20,
                      color: ColorsConstants.primaryColor.withOpacity(0.7),
                    ),
                  ),
                ),
                ListTile(
                  selected: selectedIndex == 0,
                  selectedColor: ColorsConstants.laranja,
                  title: Row(
                    children: [
                      Image.asset(
                        CustomIcons.dashboardOn,
                        width: 20,
                        height: 20,
                        color: selectedIndex == 0
                            ? ColorsConstants.laranja
                            : ColorsConstants.cardColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Dashboard',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: selectedIndex == 0
                              ? ColorsConstants.laranja
                              : ColorsConstants.cardColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    setState(() {
                      selectedIndex = 0;
                    });
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  selected: selectedIndex == 1,
                  selectedColor: ColorsConstants.laranja,
                  title: Row(
                    children: [
                      Image.asset(
                        CustomIcons.produtosOff,
                        width: 20,
                        height: 20,
                        color: selectedIndex == 1
                            ? ColorsConstants.laranja
                            : ColorsConstants.cardColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Produtos',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: selectedIndex == 1
                              ? ColorsConstants.laranja
                              : ColorsConstants.cardColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    setState(() {
                      selectedIndex = 1;
                    });
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  selected: selectedIndex == 2,
                  selectedColor: ColorsConstants.laranja,
                  title: Row(
                    children: [
                      Image.asset(
                        CustomIcons.categoriaOff,
                        width: 20,
                        height: 20,
                        color: selectedIndex == 2
                            ? ColorsConstants.laranja
                            : ColorsConstants.cardColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Categorias',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: selectedIndex == 2
                              ? ColorsConstants.laranja
                              : ColorsConstants.cardColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    setState(() {
                      selectedIndex = 2;
                    });
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  selected: selectedIndex == 3,
                  selectedColor: ColorsConstants.laranja,
                  title: Row(
                    children: [
                      Image.asset(
                        CustomIcons.pagamento,
                        width: 20,
                        height: 20,
                        color: selectedIndex == 3
                            ? ColorsConstants.laranja
                            : ColorsConstants.cardColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Pagamentos',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: selectedIndex == 3
                              ? ColorsConstants.laranja
                              : ColorsConstants.cardColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    setState(() {
                      selectedIndex = 3;
                    });
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  selected: selectedIndex == 4,
                  selectedColor: ColorsConstants.laranja,
                  title: Row(
                    children: [
                      Image.asset(
                        CustomIcons.perfilOff,
                        width: 20,
                        height: 20,
                        color: selectedIndex == 4
                            ? ColorsConstants.laranja
                            : ColorsConstants.cardColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Perfil',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: selectedIndex == 4
                              ? ColorsConstants.laranja
                              : ColorsConstants.cardColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    setState(() {
                      selectedIndex = 4;
                    });
                    Navigator.pop(context);
                  },
                ),

                ListTile(
                  // selected: selectedIndex == 4,
                  selectedColor: ColorsConstants.buttonColor,
                  title: Row(
                    children: [
                      Icon(
                        Icons.logout,
                        size: 20,
                        color: ColorsConstants.appBarMeatColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Sair',
                        style: context.cusotomFontes.textRegular.copyWith(
                          color: ColorsConstants.appBarMeatColor,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    Provider.of<AdmProvider>(context, listen: false).logout();
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(Rotas.loginAdm, (route) => false);
                  },
                ),
              ],
            ),
          ),
          body: _buildPage(selectedIndex),
          // IndexedStack(
          //   index: selectedIndex,
          //   children: [
          //     DashboardPage(),
          //     ProdutoPage(),
          //     CategoriasPage(),
          //     AdmPerfilPage(),
          //   ],
          // ),
        );
      },
    );
  }

  String getNome() {
    if (admModel.nome!.isEmpty) {
      return "";
    }
    String nomefinal = "";
    List<String> nomes = admModel.nome!.split(" ");
    if (nomes.length > 1) {
      nomefinal = '${nomes[0][0]}${nomes[nomes.length - 1][0]}';
    } else {
      try {
        nomefinal = nomes[0].substring(0, 2);
      } catch (e) {
        nomefinal = admModel.nome!;
      }
    }
    return nomefinal;
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return DashboardPage(); // Vai rodar o initState toda vez
      case 1:
        return ProdutoPage();
      case 2:
        return CategoriasPage();
      case 3:
        return PagamentosPage();
      case 4:
        return AdmPerfilPage();
      default:
        return DashboardPage();
    }
  }
}
