// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/models/usuario_model.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_page.dart';
import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_controller.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeCustomerPage extends StatefulWidget {
  const HomeCustomerPage({super.key});

  @override
  State<HomeCustomerPage> createState() => _HomeCustomerPageState();
}

class _HomeCustomerPageState
    extends BaseState<HomeCustomerPage, HomeCustomerController> {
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

  @override
  void onReady() async {
    super.onReady();
    await controller.findAllCategorys(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leadingWidth: 400,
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
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Bem-vindo de volta",
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
                  ),
                  Text(
                    usuarioModel.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Provider.of<AuthProvider>(context, listen: false).clearAuthData();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Rotas.login, (route) => false);
            },
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: CircleAvatar(child: Icon(Icons.notifications_none)),
            ),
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
        return DashboardCustomerPage(); // Vai rodar o initState toda vez
      case 1:
        return DashboardCustomerPage();
      case 2:
        return DashboardCustomerPage();
      case 3:
        return DashboardCustomerPage();
      default:
        return DashboardCustomerPage();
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
}
