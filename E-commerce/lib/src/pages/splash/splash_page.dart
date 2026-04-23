// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  @override
  Widget build(BuildContext context) {
    // 1. Lógica de Tablet (Baseada em largura, independente de ser Web ou Mobile)
    final double width = MediaQuery.of(context).size.width;
    final bool isTablet = width >= 600 && width < 1024;
    final bool isDesktop = width >= 1024;

    return Scaffold(
      backgroundColor: CustomColors.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- LOGO: Tamanho ajustado por dispositivo ---
            Icon(
              Icons.shopping_cart_outlined,
              size: isDesktop ? 200 : (isTablet ? 150 : 100),
              color: CustomColors.actionsColor,
            ),

            const SizedBox(height: 40),

            // --- COMPONENTE DE CARREGAMENTO: Verificação por Plataforma ---
            _buildPlatformLoading(),

            const SizedBox(height: 20),

            // --- TEXTO: Ajustado para o contexto ---
            Text(
              isDesktop ? "E-COMMERCE WEB" : "E-COMMERCE MOBILE",
              style: TextStyle(
                color: Colors.white,
                letterSpacing: isDesktop ? 10 : 4,
                fontWeight: FontWeight.w300,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return const SizedBox(
        width: 250,
        child: Column(
          children: [
            LinearProgressIndicator(
              color: CustomColors.actionsColor,
              backgroundColor: Colors.white10,
            ),
            // SizedBox(height: 8),
            // Text(
            //   "Otimizando para navegador...",
            //   style: TextStyle(color: Colors.white54, fontSize: 10),
            // ),
          ],
        ),
      );
    }

    // 2. Se não for Web, verificamos se é iOS (Mobile/Tablet Apple)
    // Usamos Platform.isIOS dentro de um check de !kIsWeb para não dar erro no browser
    if (Platform.isIOS) {
      return const CircularProgressIndicator.adaptive(
        valueColor: AlwaysStoppedAnimation(CustomColors.actionsColor),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return const CircularProgressIndicator(
      color: CustomColors.actionsColor,
      strokeWidth: 3,
    );
  }

  void _navigateToNext() {
    Future.delayed(const Duration(seconds: 5), () {
      if (Provider.of<AuthProvider>(context, listen: false).isAuthenticated) {
        if (Provider.of<AuthProvider>(context, listen: false).role?.name ==
            "SELLER") {
          Navigator.pushReplacementNamed(context, Rotas.homeSeller);
        } else {
          Navigator.pushReplacementNamed(context, Rotas.homeCustomer);
        }
      } else {
        Navigator.pushReplacementNamed(context, Rotas.login);
      }
    });
  }
}
