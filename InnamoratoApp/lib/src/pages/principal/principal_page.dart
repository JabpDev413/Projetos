import 'package:flutter/material.dart';
import 'package:innamoratoapp/src/pages/home/home_page.dart';
import 'package:innamoratoapp/src/pages/ordem/ordem_page.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_page.dart';

class PrincipalPage extends StatefulWidget {
  const PrincipalPage({super.key});

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {
  List<Map<String, dynamic>> listaOrdenes = [];
  int _currentIndex = 0;
  int qtdeNotificacoes = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: SafeArea(
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: onTap,

          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, size: 20),
              selectedIcon: Icon(Icons.home, size: 20),
              label: 'Cardapio',
            ),

            NavigationDestination(
              icon: Icon(Icons.receipt_outlined, size: 20),
              selectedIcon: Icon(Icons.receipt, size: 20),
              label: 'Pedidos',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined, size: 20),
              selectedIcon: Icon(Icons.shopping_cart, size: 20),
              label: 'Carrinho',
            ),
          ],
        ),
      ),
      body: <Widget>[
        HomePage(
          onChanged: (lista) {
            setState(() {
              listaOrdenes = List.from(lista);
            });
          },
        ),
        PedidosPage(),
        OrdemPage(ordem: listaOrdenes),
      ][_currentIndex],
    );
  }

  void onTap(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }
}
