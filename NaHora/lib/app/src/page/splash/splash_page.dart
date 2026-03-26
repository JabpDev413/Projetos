import 'dart:async';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/home/home_adm_page.dart';
import 'package:nahora/app/src/admin/login/login_adm_page.dart';
import 'package:nahora/app/src/client/page/home/home_page.dart';
import 'package:nahora/app/src/client/page/login/login_page.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_home_page.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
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

    Future.delayed(Duration(seconds: 2), () {
      _timer.cancel();
      if (mounted) {
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (_) => const HomePage()),
        // );
        isWeb();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        child: CircleAvatar(
          radius: !kIsWeb ? context.percentWidth(0.1) : 50,
          backgroundColor: Colors.transparent,
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: Duration(milliseconds: 600),
            child: Image.asset(
              ImageConstants.burger,
              width: 1000,
              height: 1000,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> isWeb() async {
    if (kIsWeb) {
      if (Provider.of<AdmProvider>(context, listen: false).isAuth) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeAdmPage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginAdmPage()),
        );
      }
    } else {
      if (Provider.of<AuthProvider>(context, listen: false).isAuth) {
        if (Provider.of<AuthProvider>(context, listen: false).usuarioLogado ==
            "CLIENTE") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const EntregadorHomePage()),
          );
        }
      } else if (!Provider.of<AuthProvider>(context, listen: false).isAuth) {
        log(Provider.of<AuthProvider>(context, listen: false).usuarioLogado);
        if (Provider.of<AuthProvider>(
          context,
          listen: false,
        ).usuarioLogado.isEmpty) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } else if (Provider.of<AuthProvider>(
              context,
              listen: false,
            ).usuarioLogado ==
            "CLIENTE") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        }
      }
    }
  }
}
