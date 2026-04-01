import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSellerPage extends StatefulWidget {
  const HomeSellerPage({super.key});

  @override
  State<HomeSellerPage> createState() => _HomeSellerPageState();
}

class _HomeSellerPageState extends State<HomeSellerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendedor')),
      body: Center(
        child: Column(
          children: [
            Text(
              Provider.of<AuthProvider>(
                context,
                listen: false,
              ).usuario.toString(),
            ),
            ElevatedButton(
              onPressed: () {
                Provider.of<AuthProvider>(
                  context,
                  listen: false,
                ).clearAuthData();
                if (!Provider.of<AuthProvider>(
                  context,
                  listen: false,
                ).isAuthenticated) {
                  Navigator.pushReplacementNamed(context, Rotas.login);
                }
              },
              child: Text("sair"),
            ),
          ],
        ),
      ),
    );
  }
}
