import 'dart:async';

import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/router/rotas.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/custom_images.dart';
import 'package:innamoratoapp/src/providers/auth_provider.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _opacity = 1.0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(milliseconds: 700), (timer) {
      setState(() {
        _opacity = _opacity == 1.0 ? 0.0 : 1.0;
      });
    });
    Future.delayed(Duration(seconds: 5), () {
      _timer.cancel();
      if (mounted) {
        loading();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              minRadius: 40,
              child: SizedBox(
                width: 200,
                height: 200,
                child: Image.asset(
                  LogoConstants.logo,
                  alignment: Alignment.center,
                  cacheHeight: 150,
                  cacheWidth: 150,
                ),
              ),
            ),
          ),
          LoadingAnimationWidget.newtonCradle(
            color: ColorsConstants.azulColor,
            size: 60,
          ),
          Text('Preparando o ambiente', textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Future<void> loading() async {
    bool isAuth = Provider.of<AuthProvider>(context, listen: false).isAuth;
    if (isAuth) {
      Provider.of<WebSocketProvider>(context, listen: false).conectar();
      Navigator.of(context).pushReplacementNamed(Rotas.principal);
    } else {
      Navigator.of(context).pushReplacementNamed(Rotas.registrar);
    }
  }
}
