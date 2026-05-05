// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/models/categorias_model.dart';
import 'package:ecommerce/src/models/usuario_model.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_page.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_page.dart';
import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_page.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/produtos_seller_page.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSellerPage extends StatefulWidget {
  const HomeSellerPage({super.key});

  @override
  State<HomeSellerPage> createState() => _HomeSellerPageState();
}

class _HomeSellerPageState
    extends BaseState<HomeSellerPage, HomeSellerController> {
  late bool value;
  @override
  onReady() {
    super.onReady();
    controller.findAllCategorys(context);
  }

  @override
  void initState() {
    super.initState();
    value = Provider.of<AuthProvider>(
      context,
      listen: false,
    ).usuario!.ativeStore;
  }

  UsuarioModel usuarioModel = UsuarioModel(
    name: '',
    role: '',
    avatar: '',
    email: '',
    password: '',
    taxId: '',
    nameStore: '',
    ativeStore: false,
    endereco: '',
    telefone: '',
    alertEmail: true,
    alertPushNotification: true,
  );
  CategoriasModel categoriasModel = CategoriasModel(
    id: 0,
    nome: '',
    descricao: '',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leadingWidth: 200,
        leading: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.primaryColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    getNome(),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.primaryColor
                          : CustomColors.backgroundColor,
                    ),
                  ),
                ),
              ),
              Column(
                children: [
                  Text(usuarioModel.name),
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.6,
                        child: Switch(
                          // activeColor: ColorsConstants.laranja,
                          activeColor: CustomColors.backgroundColor,
                          activeTrackColor: Colors.green,
                          value: value,
                          onChanged: (v) {
                            ativeStore();
                          },
                        ),
                      ),
                      Text("Online"),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: CircleAvatar(child: Icon(Icons.notifications_none)),
          ),
        ],
        backgroundColor: ThemeSistema().temaSistema(context)
            ? CustomColors.black
            : CustomColors.backgroundColor,
        shape: Border(
          bottom: BorderSide(
            width: 1,
            color: !ThemeSistema().temaSistema(context)
                ? CustomColors.primaryColor.withOpacity(0.4)
                : CustomColors.backgroundColor.withOpacity(0.4),
          ),
        ),
      ),
      bottomNavigationBar: Consumer<AuthProvider>(
        builder: (context, nav, child) {
          return SafeArea(
            child: NavigationBar(
              selectedIndex: nav.indiceAtual,
              onDestinationSelected: onTap,

              destinations: [
                NavigationDestination(
                  icon: Icon(Icons.grid_view_outlined, size: 20),
                  selectedIcon: Icon(Icons.grid_view_rounded, size: 20),
                  label: 'Dashboard',
                  tooltip: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.inventory_2_outlined, size: 20),
                  selectedIcon: Icon(Icons.inventory_2_rounded, size: 20),
                  label: 'Produtos',
                ),

                NavigationDestination(
                  icon: Icon(Icons.bar_chart_outlined, size: 20),
                  selectedIcon: Icon(
                    Icons.stacked_bar_chart_outlined,
                    size: 20,
                  ),
                  label: 'Pedidos',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined, size: 20),
                  selectedIcon: Icon(Icons.settings, size: 20),
                  label: 'Config.',
                  tooltip: 'Configurações',
                ),
              ],
            ),
          );
        },
      ),
      body: Consumer<AuthProvider>(
        builder: (context, nav, child) {
          return SafeArea(child: _buildPage(nav.indiceAtual));
        },
      ),
    );
  }

  String getNome() {
    usuarioModel =
        Provider.of<AuthProvider>(context, listen: false).usuario ??
        UsuarioModel(
          name: '',
          role: '',
          avatar: '',
          email: '',
          password: '',
          taxId: '',
          ativeStore: false,
          nameStore: '',
          endereco: '',
          telefone: '',
          alertEmail: true,
          alertPushNotification: true,
        );
    if (usuarioModel.name.isEmpty) {
      return "";
    }
    String nomefinal = "";
    List<String> nomes = usuarioModel.name.split(" ");
    if (nomes.length > 1) {
      nomefinal = '${nomes[0][0]}${nomes[nomes.length - 1][0]}';
    } else {
      try {
        nomefinal = nomes[0].substring(0, 2);
      } catch (e) {
        nomefinal = usuarioModel.name;
      }
    }
    return nomefinal;
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return DashboardSellerPage(); // Vai rodar o initState toda vez
      case 1:
        return ProdutosSellerPage();
      case 2:
        return PedidosSellerPage();
      case 3:
        return ConfiguracaoSellerPage();
      default:
        return DashboardSellerPage();
    }
  }

  void onTap(int index) {
    if (Provider.of<AuthProvider>(context, listen: false).indiceAtual ==
        index) {
      return;
    }
    setState(() {
      Provider.of<AuthProvider>(context, listen: false).mudarAba(index);
    });
  }

  void ativeStore() async {
    setState(() {
      value = !value;
    });
    await controller.ativeStore(value, context);
  }
}
