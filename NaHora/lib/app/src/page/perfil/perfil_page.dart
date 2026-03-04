import 'package:flutter/material.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends State<PerfilPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Container(
        child: ElevatedButton(
          onPressed: () {
            Provider.of<AuthProvider>(context, listen: false).logout();
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(Rotas.login, (route) => false);
          },
          child: Text("sair"),
        ),
      ),
    );
  }
}
