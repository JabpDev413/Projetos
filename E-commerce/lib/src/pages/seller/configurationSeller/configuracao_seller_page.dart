import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/widget_cofigaracao_web.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/widget_configuracao_android.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ConfiguracaoSellerPage extends StatefulWidget {
  const ConfiguracaoSellerPage({super.key});

  @override
  State<ConfiguracaoSellerPage> createState() => _ConfiguracaoSellerPageState();
}

class _ConfiguracaoSellerPageState extends State<ConfiguracaoSellerPage> {
  bool isNotificacaoAtiva = true;
  bool isNotificacaoEmial = true;
  String versao = '';

  @override
  void initState() {
    super.initState();
    buscaVersao();
  }

  @override
  Widget build(BuildContext context) {
    return _buildPlatformLoading();
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return SingleChildScrollView(
        child: WidgetCofigaracaoWeb(
          isNotificacaoAtiva: isNotificacaoAtiva,
          onChangedNotificacao: (value) {
            setState(() {
              isNotificacaoAtiva = value;
            });
          },
          isNotificacaoEmial: isNotificacaoEmial,
          onChangedNotificacaoEmail: (value) {
            setState(() {
              isNotificacaoEmial = value;
            });
          },
          versao: versao,
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetConfiguracaoAndroid(
        isNotificacaoAtiva: isNotificacaoAtiva,
        onChangedNotificacao: (value) {
          setState(() {
            isNotificacaoAtiva = value;
          });
        },
        isNotificacaoEmial: isNotificacaoEmial,
        onChangedNotificacaoEmail: (value) {
          setState(() {
            isNotificacaoEmial = value;
          });
        },
        versao: versao,
      ),
    );
  }

  void buscaVersao() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      versao = info.version;
    });
  }
}
